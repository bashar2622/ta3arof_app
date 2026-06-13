<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use App\Http\Resources\ProfileResource;
use App\Http\Resources\InterestResource;

class UserResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'email' => $this->email,

            // Roles & Status
            'role' => $this->role,
            'status' => $this->status,

            // Subscription
            'plan' => $this->plan,
            'is_premium' => (bool) $this->is_premium,
            'trial_ends_at' => $this->trial_ends_at,
            'current_time' => now()->timestamp,
            'profile' => new ProfileResource($this->profile),
            // Profile Progress
            // 'interests' => InterestResource::collection(
            //     $this->whenLoaded('interests')
            // ),
            // Temporary Pin (Block)
            // 'is_pinned' => $this->status === 'pinned',

            // 'pinned_remaining_seconds' => $this->when(
            //     $this->status === 'pinned' && $this->pinned_until,
            //     fn() => max(0, now()->diffInSeconds($this->pinned_until, false))
            // ),
        ];
    }
}
