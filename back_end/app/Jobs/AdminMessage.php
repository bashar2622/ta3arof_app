<?php

namespace App\Jobs;

use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

class AdminMessage implements ShouldQueue
{
    use Queueable;

    public $body;
    public $title;
    public $fcm_token;
    public $type;
    public $screen;
    public function __construct($body, $title, $fcm_token, $type, $screen)
    {
        $this->fcm_token = $fcm_token;
        $this->body = $body;
        $this->title = $title;
        $this->type = $type;
        $this->screen = $screen;
    }

    /**
     * Execute the job.
     */
    public function handle(FirebaseService $firebase): void
    {
        try {
            $firebase->sendNotification(
                $this->fcm_token,
                $this->title,
                $this->body,
                [
                    'type' => $this->type,       // الموبايل يقرأ هذا ليعرف أنها صفحة الإعجابات
                    'screen' => $this->screen, // توجيه صريح لاسم الشاشة في الموبايل
                ]
            );
        } catch (\Exception $e) {
        }
    }
}
