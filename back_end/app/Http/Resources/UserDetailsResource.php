<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class UserDetailsResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {

        return [
            'id' => $this->id,
            'email' => $this->email,
            'is_premium' => $this->is_premium,
            'role' => $this->role,
            'status' => $this->status,
            'last_login_at' => $this->last_login_at,
            'plan' => $this->plan,
            'profile' => [
                'name' => $this->profile->name,
                'birthdate' => $this->profile->birthdate,
                'gender' => $this->profile->gender,
                'bio' => $this->profile->bio,
                'avatar' => $this->profile->avatar,
                'profile_step' => $this->profile->profile_step,
                'long' => (float) $this->profile->long,
                'lat' => (float) $this->profile->lat,
                'identifier' => $this->profile->identifier,
                'country' => $this->profile->country,
                'city' => $this->profile->city,
                'country_code' => $this->profile->country_code,
                'points' => $this->wallet->points,
                'coins' => $this->wallet->coins,
                // --- حقول الأدوات الاستهلاكية (أرقام مباشرة) ---
                'streak_freezes' => $this->profile->streak_freezes,
                'super_likes' => $this->profile->super_likes_count,

                // هل المستخدم VIP حالياً؟
                'is_vip' => $this->profile->vip_until && $this->profile->vip_until->isFuture(),

                // هل الـ Boost مفعل؟
                'is_boosted' => $this->profile->boosted_until && $this->profile->boosted_until->isFuture(),

                // هل وضع التخفي مفعل؟
                'is_stealth' => $this->profile->stealth_until && $this->profile->stealth_until->isFuture(),

                // هل يستطيع رؤية المعجبين؟
                'can_see_likes' => $this->profile->see_likes_until && $this->profile->see_likes_until->isFuture(),

                // --- حقول إضافية للزينة (إذا كنت تريد إرسال الوقت المتبقي كنص فقط للعرض) ---
                'vip_remaining_hours' => $this->profile->vip_until && $this->profile->vip_until->isFuture()
                    ? (int) now()->diffInMinutes($this->profile->vip_until)
                    : 0,
            ],
            'interests' => $this->interests->map(function ($interest) {
                return [
                    'id' => $interest->id,
                    'name' => $interest->name,
                ];
            }),
            'achievement_badges' => $this->achievementBadges->map(function ($badge) {
                return [
                    'id' => $badge->id,
                    'name' => $badge->name,
                ];
            }),
        ];
    }
}
