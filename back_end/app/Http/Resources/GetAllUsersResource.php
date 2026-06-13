<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class GetAllUsersResource extends JsonResource
{
    public function toArray($request)
    {
        return [
            'id' => $this->id,
            'email' => $this->email,
            'role' => $this->role,
            'status' => $this->status,
            'last_seen' => $this->last_seen,
            'created_at' => $this->created_at,
            'is_premium' => $this->is_premium,
            'plan' => $this->plan,
            // نمرر البروفايل للـ Resource الخاص به لمعالجة الـ Logic الزمني
            'profile' => new ProfileResource($this->whenLoaded('profile')),
            'achievementBadges' => $this->whenLoaded('achievementBadges'),
            'interests' => $this->whenLoaded('interests'),
            'badges' => $this->whenLoaded('achievementBadges'),
        ];
    }
}
