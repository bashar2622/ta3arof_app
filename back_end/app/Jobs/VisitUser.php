<?php

namespace App\Jobs;

use App\Models\User;
use App\Models\UserNotifications;
use App\Models\Visit;
use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class VisitUser implements ShouldQueue
{
    use Queueable;

    public $tries = 3;
    public $backoff = 30;
    public $timeout = 60;

    public $userId;
    public $visitedUserId;

    public function __construct($userId, $visitedUserId)
    {
        $this->userId = $userId;
        $this->visitedUserId = $visitedUserId;
    }
    public function handle(FirebaseService $firebase): void
    {
        // 1. جلب البيانات
        $sender = User::with('profile')->find($this->userId);
        $receiver = User::find($this->visitedUserId);

        if (!$sender || !$receiver) return;

        // 2. تنفيذ عملية قاعدة البيانات
        DB::transaction(function () {
            Visit::updateOrCreate(
                ['visitor_id' => $this->userId, 'visited_id' => $this->visitedUserId,  'last_visited_at' => now()],

            );
        });

        // 3. تحديد محتوى الرسالة بناءً على الخطة (Logic)
        // افترضت هنا أن الحقل هو plan وقيمته premium
        $isPremium = $sender->plan === 'premium';

        $body = $isPremium
            ? "قام {$sender->profile->name} بزيارة ملفك الشخصي"
            : "شخص ما قام بزيارة ملفك الشخصي، اشترك لرؤية هويته!";

        UserNotifications::create([
            'user_id'  => $this->visitedUserId,
            'actor_id' => $this->userId,
            'type'     => 'visit',
            'message'  => $body
        ]);
        // 4. إرسال الإشعار
        if ($receiver->fcm_token) {
            try {
                $firebase->sendNotification(
                    $receiver->fcm_token,
                    '',
                    $body,
                    [
                        'type' => 'visit',       // الموبايل يقرأ هذا ليعرف أنها صفحة الإعجابات
                        'screen' => 'notifications', // توجيه صريح لاسم الشاشة في الموبايل
                        'visitor_id' => $this->userId,
                        'is_premium_sender' => $isPremium ? '1' : '0' // مفيد للموبايل لتمكين ميزات معينة
                    ]
                );
                Log::info("Notification sent to user: {$this->visitedUserId}");
            } catch (\Exception $e) {
                Log::error("Firebase error: " . $e->getMessage());
            }
        }
    }

    public function failed(\Throwable $exception): void
    {
        Log::error("فشل نهائي في تنفيذ إعجاب المستخدم {$this->userId}: " . $exception->getMessage());

        // هنا يمكنك إرسال إشعار للمدير أو تسجيل الخطأ في جدول خاص
    }
}
