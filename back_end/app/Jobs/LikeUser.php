<?php

namespace App\Jobs;

use App\Models\User;
use App\Models\Like;
use App\Models\UserNotifications;
use App\Notifications\SendLikeNotification;
use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class LikeUser implements ShouldQueue
{
    use Queueable;

    public $tries = 3;
    public $backoff = 30;
    public $timeout = 60;

    public $userId;
    public $likedUserId;

    public function __construct($userId, $likedUserId)
    {
        $this->userId = $userId;
        $this->likedUserId = $likedUserId;
    }
    public function handle(FirebaseService $firebase): void
    {
        // 1. جلب البيانات
        $sender = User::with('profile')->find($this->userId);
        $receiver = User::find($this->likedUserId);

        if (!$sender || !$receiver) return;

        // 2. تنفيذ عملية قاعدة البيانات
        DB::transaction(function () {
            Like::updateOrCreate(
                ['user_id' => $this->userId, 'liked_user_id' => $this->likedUserId],
                ['is_liked' => true, 'created_at' => now()]
            );
        });
        $receiver->notify(new SendLikeNotification($sender));
        // 3. تحديد محتوى الرسالة بناءً على الخطة (Logic)
        // افترضت هنا أن الحقل هو plan وقيمته premium
        // $isPremium = $sender->plan === 'premium';

        // $body = $isPremium
        //     ? "قام {$sender->profile->name} بالإعجاب بملفك الشخصي"
        //     : "شخص ما أعجب بملفك الشخصي، اشترك لرؤية هويته!";

        // UserNotifications::create([
        //     'user_id'  => $this->likedUserId,
        //     'actor_id' => $this->userId,
        //     'type'     => 'like',
        //     'message'  => $body
        // ]);
        // 4. إرسال الإشعار
        // if ($receiver->fcm_token) {
        //     try {
        //         $firebase->sendNotification(
        //             $receiver->fcm_token,
        //             'إعجاب جديد ❤️',
        //             $body,
        //             [
        //                 'type' => 'like',       // الموبايل يقرأ هذا ليعرف أنها صفحة الإعجابات
        //                 'screen' => 'notifications', // توجيه صريح لاسم الشاشة في الموبايل
        //                 'liker_id' => $this->userId,
        //                 'is_premium_sender' => $isPremium ? '1' : '0' // مفيد للموبايل لتمكين ميزات معينة
        //             ]
        //         );
        //         Log::info("Notification sent to user: {$this->likedUserId}");
        //     } catch (\Exception $e) {
        //         Log::error("Firebase error: " . $e->getMessage());
        //     }
        // }
    }

    public function failed(\Throwable $exception): void
    {
        Log::error("فشل نهائي في تنفيذ إعجاب المستخدم {$this->userId}: " . $exception->getMessage());

        // هنا يمكنك إرسال إشعار للمدير أو تسجيل الخطأ في جدول خاص
    }
}
