<?php

namespace App\Jobs;

use App\Models\User;
use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class SendResetPassword implements ShouldQueue
{
    use Queueable;

    public $userId;
    public $otp;

    public function __construct($userId, $otp)
    {
        $this->userId = $userId;
        $this->otp = $otp;
    }

    public function handle(FirebaseService $firebase): void
    {
        // 1. جلب البيانات
        $receiver = User::find($this->userId);

        Log::info("resetPassword sent to user: {$this->userId}");

        $body
            = "رمز التحقق هو : " . $this->otp;

        // 4. إرسال الإشعار
        if ($receiver->fcm_token) {
            try {
                $firebase->sendNotification(
                    $receiver->fcm_token,
                    'رمز التحقق',
                    $body,
                    [
                        'type' => 'resetPassword',       // الموبايل يقرأ هذا ليعرف أنها صفحة الإعجابات
                        'screen' => '', // توجيه صريح لاسم الشاشة في الموبايل
                        'liker_id' => $this->userId,
                    ]
                );
                Log::info("resetPassword sent to user: {$this->userId}");
            } catch (\Exception $e) {
                Log::error("Firebase error: " . $e->getMessage());
            }
        }
    }
}
