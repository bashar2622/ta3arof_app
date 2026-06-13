<?php

namespace App\Notifications;

use App\Models\User;
use App\Services\FirebaseService; // استدعاء السيرفس هنا
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Notification;
use Illuminate\Support\Facades\Log;

class SendLikeNotification extends Notification
{
    use Queueable;

    protected $sender;

    // نمرر فقط البيانات البسيطة (مثل الـ Sender)
    public function __construct($sender)
    {
        $this->sender = $sender;
    }

    public function via($notifiable): array
    {
        return ['database'];
    }

    public function toDatabase($notifiable)
    {
        $isPremium = $this->sender->plan === 'premium';
        $body = $isPremium
            ? "قام {$this->sender->profile->name} بالإعجاب بملفك الشخصي"
            : "شخص ما أعجب بملفك الشخصي، اشترك لرؤية هويته!";

        $this->sendManualFcm($notifiable, $body, $isPremium);
        return [
            'actor_id' => $this->sender->id,
            'type' => 'like',
            'actor_avatar' => $this->sender->profile->avatar,
            'message' => $isPremium
                ? "قام {$this->sender->profile->name} بالإعجاب بملفك الشخصي"
                : "شخص ما أعجب بملفك الشخصي، اشترك لرؤية هويته!",
        ];
    }

    // لارافيل يحقن السيرفس تلقائياً هنا إذا طلبتها في الدالة (Method Injection)
    // أو يمكنك استخدام app() لجلبها
    public function toFcm($notifiable)
    {
        Log::info('fcm send successfult to user :' . $notifiable->fcm_token);

        $firebase = app(FirebaseService::class);

        $isPremium = $this->sender->plan === 'premium';
        $body = $isPremium
            ? "قام {$this->sender->profile->name} بالإعجاب بملفك الشخصي"
            : "شخص ما أعجب بملفك الشخصي، اشترك لرؤية هويته!";

        // ملاحظة: $notifiable هنا هو نفسه الـ $receiver
        try {
            if ($notifiable->fcm_token) {
                $firebase->sendNotification(
                    'eTz2HUpPQWyUV4IzXIBtU8:APA91bHire-9YnxiDWExI8L6Pz1TpDznOxk4eC28dFFbnoqnT-soQJh8j6GJdhuGVVl0sVoTO1uM8SlSVz7pxM9iatvE5LGbVWPf2w7GZVlEoC2StAeXwa8',
                    'إعجاب جديد ❤️',
                    $body,
                    [
                        'type' => 'like',
                        'screen' => 'notifications',
                        'liker_id' => $this->sender->id,
                        'is_premium_sender' => $isPremium ? '1' : '0'
                    ]
                );
            }
        } catch (\Exception $e) {
            Log::error("FCM failed: " . $e->getMessage());
        }
    }
    protected function sendManualFcm($notifiable, $body, $isPremium)
    {
        try {
            if ($notifiable->fcm_token) {
                $firebase = app(FirebaseService::class);
                $firebase->sendNotification(
                    $notifiable->fcm_token,
                    'إعجاب جديد ❤️',
                    $body,
                    [
                        'type' => 'like',
                        'screen' => 'notifications',
                        'liker_id' => $this->sender->id,
                        'is_premium_sender' => $isPremium ? '1' : '0'
                    ]
                );
                Log::info('FCM sent successfully to: ' . $notifiable->fcm_token);
            }
        } catch (\Exception $e) {
            Log::error("FCM failed: " . $e->getMessage());
        }
    }
}
