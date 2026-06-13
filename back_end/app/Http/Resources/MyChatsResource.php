<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Auth;

class MyChatsResource extends JsonResource
{

    public function toArray(Request $request): array
    {
        $authId = Auth::id();

        $otherUser = $this->sender_id == $authId
            ? $this->receiver
            : $this->sender;

        return [
            'id' => $this->id,
            'common_interests_count' => $this->common_interests_count,
            'user' => [
                'id' => $otherUser->id,
                'name' => $otherUser->profile->name,
                'avatar' => $otherUser->profile->avatar,
            ],
            // التعديل هنا: نستخدم mthod الـ lastMessage للتأكد من جلب العلاقة
            'last_message' => $this->lastMessage instanceof \App\Models\Message
                ? $this->lastMessage->message
                : null,
            'last_activity_at' => $this->last_activity_at,
        ];
    }
}
