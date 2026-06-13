<?php

namespace App\Repositories;

use App\Models\Block;
use App\Models\User;
use App\Models\Wallet;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class UserRepository
{
    protected $profileRepo;

    public function __construct(ProfileRepository $profileRepo)
    {
        $this->profileRepo = $profileRepo;
    }

    public function createUser($data)
    {
        $user = User::create([
            'email' => $data['email'],
            'password' => Hash::make($data['password']),
        ]);

        $this->profileRepo->create(['user_id' => $user->id]);
        Wallet::create([
            'user_id' => $user->id,
        ]);

        return $user;
    }

    public function getUsersQuery(Request $request)
    {
        $authId = $request->user()->id;

        // جلب المحظورين
        $blockedByMe = Block::where('blocker_id', $authId)->pluck('blocked_id');
        $iAmBlockedBy = Block::where('blocked_id', $authId)->pluck('blocker_id');
        $excludedIds = $blockedByMe->merge($iAmBlockedBy)->unique();

        $query = User::query()
            ->select([
                'users.id', // حدد الجدول هنا لتجنب تضارب الأسماء
                'users.email',
                'users.created_at',
                'users.role',
                'users.status',
                'users.plan',
                'users.is_premium',
                'users.last_seen',
            ])
            // انضمام لجدول البروفايل لغرض الترتيب والفلاتر
            ->join('profiles', 'users.id', '=', 'profiles.user_id')
            ->with([
                'interests:id,name',
                'achievementBadges:id,name',
                'profile', // سيبقى الـ With لسهولة الوصول للبيانات كـ Object
            ])
            ->where('users.role', 'user')
            ->where('users.id', '!=', $authId)
            ->whereNotIn('users.id', $excludedIds)
            ->where('profiles.profile_step', '>=', 3);

        // --- منطق الترتيب (Boost First) ---
        // هنا نقوم بترتيب المستخدمين الذين لديهم Boost حالي (تاريخه أكبر من الآن) في البداية
        $query->orderByRaw('profiles.boosted_until > NOW() DESC')
            ->orderBy('profiles.boosted_until', 'desc') // الأحدث في الـ boost يظهر أولاً
            ->orderBy('users.created_at', 'desc');     // ثم الترتيب العادي حسب الأحدث تسجيلاً

        // الفلاتر (تم اختصارها لتعمل مع الـ Join مباشرة بدلاً من whereHas لسرعة الأداء)
        if ($request->filled('gender')) {
            $query->where('profiles.gender', $request->gender);
        }

        if ($request->filled('age')) {
            $query->where('profiles.age', $request->age);
        }

        if ($request->filled('nearby')) {
            $city = $request->user()->profile->city;
            $query->where('profiles.city', $city);
        }

        return $query;
    }

    public function updatePlain(User $user)
    {
        $user->update([
            'plan' => 'trial',
            'trial_ends_at' => now()->addHour(2),
        ]);
    }

    public function getUserByEmail(string $email): ?User
    {
        return User::where('email', $email)->first();
    }

    public function attempt(array $credentials): bool
    {
        return Auth::attempt($credentials);
    }

    public function checkPinUser(User $user): void
    {
        if ($user->failed_login_attempts === 5) {
            $user->update([
                'status' => 'pinned',
                'pinned_until' => now()->addMinutes(15),
            ]);
        }
        if ($user->failed_login_attempts < 10 && $user->failed_login_attempts > 5) {
            $user->update([
                'status' => 'pinned',
                'pinned_until' => now()->addHours(2),
            ]);
        }
        if ($user->failed_login_attempts > 15) {
            $user->update([
                'status' => 'pinned',
                'pinned_until' => now()->addHours(48),
            ]);
        }
    }

    public function activateUser(User $user): void
    {
        $user->update([
            'status' => 'active',
            'pinned_until' => null,
            'failed_login_attempts' => 0,
        ]);
    }

    public function resetLoginAttempts(User $user): void
    {
        $user->update([
            'failed_login_attempts' => 0,
            'last_login_at' => now(),
        ]);
    }

    public function passwordReset($email, $otp)
    {
        DB::table('password_reset_tokens')->updateOrInsert(
            ['email' => $email],
            [
                'token' => $otp,
                'created_at' => Carbon::now(),
            ]
        );
    }

    public function checkOtp($email)
    {

        $record = DB::table('password_reset_tokens')
            ->where('email', $email)
            ->orderBy('created_at', 'desc')
            ->first();

        return $record;
    }

    public function deleteOtp($email)
    {
        // حذف السجل بالكامل المرتبط بهذا الإيميل
        return DB::table('password_reset_tokens')
            ->where('email', $email)
            ->delete();
    }

    public function checkEmail($email)
    {

        $record = DB::table('password_reset_token')
            ->where('email', $email)
            ->first();
    }
    // UserRepository.php

    public function updatePassword($email, $newPassword)
    {
        // تحديث كلمة مرور المستخدم وحذف سجل الـ OTP في "Transaction" واحد لضمان الدقة
        return DB::transaction(function () use ($email, $newPassword) {
            // 1. تحديث كلمة المرور
            User::where('email', $email)->update([
                'password' => Hash::make($newPassword),
            ]);

            // 2. حذف سجل الرمز بالكامل (Row) كما اتفقنا سابقاً
            DB::table('password_reset_tokens')->where('email', $email)->delete();

            return true;
        });
    }
}
