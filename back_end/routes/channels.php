<?php

use Illuminate\Support\Facades\Broadcast;


Broadcast::channel('users-status', function ($user) {
    $user->update([
        'last_seen' => now()
    ]);

    return [
        'id' => $user->id,
        'name' => $user->profile?->name ?? 'User ' . $user->id
    ];
});

Broadcast::channel('chat.{connectionId}', function ($user, $connectionId) {
    // التحقق من أن المستخدم هو صاحب الطلب أو مستقبله في جدول Connections
    return \App\Models\Connection::where('id', $connectionId)
        ->where(function ($q) use ($user) {
            $q->where('sender_id', $user->id)
                ->orWhere('receiver_id', $user->id);
        })->exists();
});
