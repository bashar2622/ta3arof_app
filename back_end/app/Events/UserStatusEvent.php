<?php

namespace App\Events;

use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\PresenceChannel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcastNow; // مهم جداً
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class UserStatusEvent implements ShouldBroadcastNow
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    public function __construct(
        public int $userId,
        public bool $isOnline,
        public string $lastSeen = "" // نجعلها اختيارية في الـ constructor
    ) {
        // نجعل السيرفر هو من يقرر شكل الوقت
        $this->lastSeen = $isOnline ? "نشط الآن" : now()->diffForHumans();
    }
    // القناة التي سنبث عليها (سنستخدم قناة عامة حالياً للتسهيل)
    public function broadcastOn(): array
    {
        return [
            new PresenceChannel('users-status'),
        ];
    }

    // الاسم الذي سيسمع له تطبيق Flutter
    public function broadcastAs(): string
    {
        return 'UserStatusChanged';
    }
}
