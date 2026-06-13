<?php

namespace App\Jobs;

use App\Models\User;
use App\Services\FirebaseService;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

class SendGlobalNotification implements ShouldQueue
{
    use Queueable;

    public $body;
    public $title;
    public function __construct($body, $title)
    {
        $this->body = $body;
        $this->title = $title;
    }

    /**
     * Execute the job.
     */
    public function handle(FirebaseService $firebase): void
    {
        User::whereNotNull('fcm_token')->chunk(200, function ($users) use ($firebase) {
            foreach ($users as $user) {
                $firebase->sendNotification(
                    $user->fcm_token,
                    $this->title,
                    $this->body,
                    [
                        'type' => 'admin',
                        'screen' => '',
                    ]
                );
            }
        });
    }
}
