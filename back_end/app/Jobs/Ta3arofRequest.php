<?php

namespace App\Jobs;

use App\Models\UserNotifications;
use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use App\Traits\ApiResponseTrait;
use Illuminate\Support\Facades\Log;

class Ta3arofRequest implements ShouldQueue
{
    use Queueable;
    use ApiResponseTrait;

    public $tries = 3;
    public $backoff = 30;
    public $timeout = 60;

    public $senderId;
    public $recieverId;
    public $fcm_token;
    public $name;
    public function __construct($senderId, $recieverId, $fcm_token, $name)
    {
        $this->senderId = $senderId;
        $this->recieverId = $recieverId;
        $this->fcm_token = $fcm_token;
        $this->name = $name;
    }

    // احذف ApiResponseTrait من هنا لأن الجوب لا يرسل رد API
    public function handle(FirebaseService $firebase): void
    {
        Log::error('Trying to send ta3arof reqeust......................');

        if (!$this->fcm_token) return; // إذا لا يوجد توكن لا داعي للمحاولة

        try {
            $firebase->sendNotification(
                $this->fcm_token,
                'طلب تعارف جديد ✨',
                "قام {$this->name} بإرسال طلب تعارف لك",
                [
                    'type' => 'like',
                    'screen' => 'notifications',
                    'sender_id' => (string) $this->senderId, // يفضل تحويله لـ string في الـ FCM
                ]
            );
            UserNotifications::create([
                'user_id'  => $this->recieverId,
                'actor_id' => $this->senderId,
                'type'     => 'request',
                'message'  => "قام {$this->name} بإرسال طلب تعارف لك"
            ]);
        } catch (\Exception $e) {
            Log::error("Firebase Fail for User {$this->recieverId}: " . $e->getMessage());
            // إذا فشل، الـ Job سيعيد المحاولة تلقائياً لأنك وضعت $tries = 3
            throw $e;
        }
    }

    public function failed(\Throwable $exception): void
    {
        Log::error("فشل نهائي في تنفيذ إعجاب المستخدم {$this->senderId}: " . $exception->getMessage());
    }
}
