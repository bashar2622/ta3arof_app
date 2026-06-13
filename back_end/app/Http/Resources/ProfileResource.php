<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class ProfileResource extends JsonResource
{
    public function toArray($request)
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'gender' => $this->gender,
            'birthdate' => $this->birthdate,
            'bio' => $this->bio,
            'avatar' => $this->avatar,
            'profile_step' => $this->profile_step,
            'long' => (float) $this->long,
            'lat' => (float) $this->lat,
            'country' => $this->country,
            'city' => $this->city,
            'country_code' => $this->country_code,
            'created_at' => $this->created_at,
            'points' => $this->user->wallet->points,
            'coins' => $this->user->wallet->coins,

            // --- حقول الأدوات الاستهلاكية (أرقام مباشرة) ---
            'streak_freezes' => $this->streak_freezes,
            'super_likes' => $this->super_likes_count,

            // هل المستخدم VIP حالياً؟
            'is_vip' => $this->vip_until && $this->vip_until->isFuture(),

            // هل الـ Boost مفعل؟
            'is_boosted' => $this->boosted_until && $this->boosted_until->isFuture(),

            // هل وضع التخفي مفعل؟
            'is_stealth' => $this->stealth_until && $this->stealth_until->isFuture(),

            // هل يستطيع رؤية المعجبين؟
            'can_see_likes' => $this->see_likes_until && $this->see_likes_until->isFuture(),

            // --- حقول إضافية للزينة (إذا كنت تريد إرسال الوقت المتبقي كنص فقط للعرض) ---
            'vip_remaining_hours' => $this->vip_until && $this->vip_until->isFuture()
                ? ($this->vip_until)
                : 0,
            'server_time' => now()->toIso8601String(),
        ];
    }
}
