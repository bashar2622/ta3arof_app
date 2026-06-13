<?php

namespace App\Events;

use App\Models\Message;
use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\PresenceChannel;
use Illuminate\Broadcasting\PrivateChannel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;
use Illuminate\Contracts\Broadcasting\ShouldBroadcastNow; // مهم جداً

class MessageSent implements ShouldBroadcastNow
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    public $message;

    public function __construct(Message $message)
    {
        $this->message = $message;
    }

    // تحديد القناة الخاصة: chat.{connection_id}
    public function broadcastOn(): array
    {
        return [
            new PrivateChannel('chat.' . $this->message->connection_id),
        ];
    }
    // اسم الحدث الذي سيستمع له Flutter
    public function broadcastAs(): string
    {
        return 'message.sent';
    }
}
