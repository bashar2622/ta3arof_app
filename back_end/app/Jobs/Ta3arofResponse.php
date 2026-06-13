<?php

namespace App\Jobs;

use App\Models\UserNotifications;
use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use App\Traits\ApiResponseTrait;
use Illuminate\Support\Facades\Log;

class Ta3arofResponse implements ShouldQueue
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
    public $action;
    public function __construct($senderId, $recieverId, $fcm_token, $name, $action)
    {
        $this->senderId = $senderId;
        $this->recieverId = $recieverId;
        $this->fcm_token = $fcm_token;
        $this->name = $name;
        $this->action = $action;
    }

    // احذف ApiResponseTrait من هنا لأن الجوب لا يرسل رد API
    public function handle(FirebaseService $firebase): void
    {
        Log::error('Trying to send ta3arof reqeust......................');

        $body = $this->action == 'accepted' ? "شو ناطر بعد ما {$this->name}🤩🔥 قبل طلب التعارف " : "للاسف {$this->name} رفض طلب التعارف";
        $noty = $this->action == 'accepted' ? "تم قبول طلب التعارف الذي ارسلته الى {$this->name}" : "تم رفض طلب التعارف الذي ارسلته الى {$this->name}";

        if (!$this->fcm_token) return; // إذا لا يوجد توكن لا داعي للمحاولة

        try {
            $firebase->sendNotification(
                $this->fcm_token,
                '',
                $body,
                [
                    'type' => 'request',
                    'screen' => 'notifications',
                    'sender_id' => (string) $this->senderId, // يفضل تحويله لـ string في الـ FCM
                ]
            );
            UserNotifications::create([
                'user_id'  => $this->senderId, // ✅
                'actor_id' => $this->recieverId, // اللي رد
                'type'     => 'match',
                'message'  => $noty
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
