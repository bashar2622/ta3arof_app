<?php

namespace App\Listeners;

use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Broadcasting\Events\PresenceChannelMemberRemoved;
use Laravel\Reverb\Events\MemberLeft;
use App\Models\User;
use Illuminate\Support\Facades\Log;

class UpdateUserOfflineStatus
{

    public function handle(App\Listeners\PresenceChannelMemberRemoved $event)
    {
        // في Reverb، المعرف يكون غالباً في $event->userId مباشرة أو داخل مصفوفة الـ user
        $userId = $event->userId ?? ($event->user['id'] ?? null);
        Log::info("Attempting to offline User ID: " . $userId);

        if ($userId) {
            User::where('id', $userId)->update([
                'is_online' => false,
                'last_seen' => now()
            ]);

            Log::info("User $userId is now OFFLINE.");

            // بث التحديث للآخرين
            broadcast(new \App\Events\UserStatusEvent($userId, false, now()->diffForHumans()))->toOthers();
        }
    }
}
