<?php

namespace App\Services;

use App\Models\Offer;
use App\Models\User;
use Exception;
use Illuminate\Support\Facades\DB;

class OfferService
{
    public function grantOfferReward(User $user, int $offerId): array
    {
        $offer = Offer::findOrFail($offerId);
        $now = now();

        // 1️⃣ التأكد من صلاحية العرض زمنياً
        if (! $offer->is_active || $offer->start_at > $now || $offer->end_at < $now) {
            throw new Exception('العرض غير متاح الآن');
        }

        // 2️⃣ جلب سجل المستخدم لهذا العرض تحديداً (Pivot Record)
        // نستخدم find(offer_id) للوصول لبيانات الـ Pivot الخاصة بهذا العرض فقط
        $userOffer = $user->offers()->where('offer_id', $offerId)->first();
        $currentClaims = $userOffer ? $userOffer->pivot->claimed_count : 0;

        if ($currentClaims >= $offer->max_claims) {
            throw new Exception('لقد استنفدت الحد الأقصى لهذا العرض');
        }

        // 3️⃣ تنفيذ العملية داخل Transaction لضمان سلامة البيانات
        return DB::transaction(function () use ($user, $offer, $currentClaims) {

            // التحقق من حالة تجميد المحفظة (أمان إضافي)
            if ($user->wallet && $user->wallet->is_wallet_frozen) {
                throw new Exception('لا يمكن تنفيذ العملية، المحفظة مجمدة');
            }

            switch ($offer->type) {
                case 'coins':
                case 'video_reward':
                    $user->wallet()->decrement('coins', $offer->price ?? 0);
                    $user->wallet()->increment('coins', $offer->value ?? 0);
                    break;

                case 'points':
                    $user->wallet()->increment('points', $offer->value ?? 0);
                    break;

                case 'discount':
                    $user->coupons()->create([
                        'offer_id' => $offer->id,
                        'value' => $offer->value,
                        'expires_at' => $offer->end_at,
                    ]);
                    break;

                default:
                    throw new Exception('نوع العرض غير معروف');
            }

            // 4️⃣ التحديث الذكي: زيادة الـ claimed_count في الجدول الوسيط
            // syncWithoutDetaching تضمن عدم تكرار السجل وتحديثه إذا وجد
            $user->offers()->syncWithoutDetaching([
                $offer->id => [
                    'claimed_count' => $currentClaims + 1,
                ],
            ]);

            return [
                'success' => true,
                'message' => 'تم منح العرض بنجاح',
                'offer_type' => $offer->type,
                'value' => $offer->value,
            ];
        });
    }
}
