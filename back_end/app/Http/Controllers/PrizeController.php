<?php

namespace App\Http\Controllers;

use App\Models\Prize;
use App\Models\UserPrizeHistory;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class PrizeController extends Controller
{
    use ApiResponseTrait;

    /**
     * Display a listing of the resource.
     */
    public function index()
    {

        $prizes = Prize::all();

        return $this->successResponse($prizes);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }

    public function spin(Request $request)
    {
        $user = Auth::user();

        // 1. جلب كل الجوائز من القاعدة
        $prizes = Prize::all();

        // 2. حساب مجموع كل الاحتمالات
        $totalWeight = $prizes->sum('chance');

        // 3. اختيار رقم عشوائي بين 1 وإجمالي الأوزان
        $random = rand(1, $totalWeight);
        $currentWeight = 0;
        $winningIndex = 0;

        foreach ($prizes as $index => $prize) {
            $currentWeight += $prize->chance;
            if ($random <= $currentWeight) {
                $winningIndex = $index; // هذا هو القسم الذي ستتوقف عنده العجلة
                $wonPrize = $prize;
                break;
            }
        }
        $this->applyPrize($wonPrize, $user);
        // 4. (اختياري) سجل في قاعدة البيانات أن المستخدم لعب اليوم ولماذا فاز
        UserPrizeHistory::create([
            'user_id' => $user->id,
            'type' => $wonPrize->type,
            'name' => $wonPrize->name,
            'value' => $wonPrize->value,

        ]);

        return response()->json([
            'winning_index' => $winningIndex,
            'prize' => $wonPrize,
        ]);
    }

    public function applyPrize($prize, $user)
    {
        // نضمن أننا نتعامل مع البروفايل مباشرة لتسهيل العمليات
        $profile = $user->profile;

        switch ($prize->type) {
            // 1. العملات والنقاط (زيادة رصيد رقمي)
            case 'points':
                $profile->increment('points', $prize->value);
                break;

            case 'coins':
                $profile->increment('coins', $prize->value);
                break;

                // 2. الجوائز الزمنية (إضافة وقت على الوقت الحالي)
            case 'boost':
                // إذا كان المستخدم لديه Boost فعال أصلاً، نزيد عليه، وإلا نبدأ من الآن
                $currentBoost = $profile->boosted_until && $profile->boosted_until->isFuture()
                    ? $profile->boosted_until
                    : now();
                $profile->update(['boosted_until' => $currentBoost->addMinutes($prize->value)]);
                break;

            case 'stealth':
                $currentStealth = $profile->stealth_until && $profile->stealth_until->isFuture()
                    ? $profile->stealth_until
                    : now();
                $profile->update(['stealth_until' => $currentStealth->addMinutes($prize->value)]);
                break;

            case 'see_likes':
                // هنا القيمة بالـ Seeder كانت 1 (يوم)، سنحولها لساعات أو أيام
                $currentSee = $profile->see_likes_until && $profile->see_likes_until->isFuture()
                    ? $profile->see_likes_until
                    : now();
                $profile->update(['see_likes_until' => $currentSee->addDays($prize->value)]);
                break;

            case 'vip':
                $currentVip = $profile->vip_until && $profile->vip_until->isFuture()
                    ? $profile->vip_until
                    : now();
                $profile->update(['vip_until' => $currentVip->addDays($prize->value)]);
                break;

                // 3. الممتلكات الرقمية (علاقة Many-to-Many)
            case 'frame':
                // نستخدم syncWithoutDetaching عشان لو فاز بنفس الإطار مرتين ما يتكرر أو يختفي
                $user->frames()->syncWithoutDetaching([$prize->value]);
                break;

            case 'badge':
                $user->badges()->syncWithoutDetaching([$prize->value]);
                break;

                // 4. الأدوات الاستهلاكية (زيادة عدد)
            case 'streak_freeze':
                $profile->increment('streak_freezes', $prize->value);
                break;

            case 'super_like':
                $profile->increment('super_likes_count', $prize->value);
                break;

                // 5. حالة لا شيء
            case 'nothing':
                // فقط سجل في الـ Log أو أرسل رسالة "حظ أوفر"
                break;
        }

        // حفظ التعديلات
        $profile->save();
    }

    public function exchange(Request $request, int $id)
    {
        $user = Auth::user();
        $prize = Prize::findOrFail($id);

        if ($user->wallet->points < $prize->price_in_points) {
            return response()->json([
                'message' => 'النقاط غير كافية',
            ], 400);
        }

        DB::transaction(function () use ($user, $prize) {
            // خصم النقاط
            $user->wallet->decrement('points', $prize->price_in_points, []);

            // تطبيق الميزة
            match ($prize->type) {
                'boost' => $user->profile->update([
                    'boosted_until' => now()->addHours($prize->value),
                ]),

                'vip' => $user->profile->update([
                    'vip_until' => now()->addDay(),
                ]),

                //   'like' => $user->wallet->increment('extra_likes', 1),

                default => null,
            };
        });

        return response()->json([
            'success' => true,
            'message' => 'تم الاستبدال بنجاح',
            'prize' => $prize,
        ]);
    }
}
