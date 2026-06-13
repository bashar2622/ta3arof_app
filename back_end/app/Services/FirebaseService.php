<?php

namespace App\Services;

use Kreait\Firebase\Factory;
use Kreait\Laravel\Firebase\Facades\Firebase;
use Kreait\Firebase\Messaging\CloudMessage;

namespace App\Services;

use Kreait\Firebase\Factory;
use Kreait\Firebase\Messaging\CloudMessage;
use GuzzleHttp\Client;

class FirebaseService
{
    protected $messaging;

    public function __construct()
    {
        // نقوم بتعريف الـ Messaging مرة واحدة عند إنشاء الخدمة
        $httpClient = new Client([
            'verify' => false, // تجاوز SSL على الويندوز
        ]);

        $factory = (new Factory)
            ->withServiceAccount(storage_path('app/firebase-credentials.json'));


        $this->messaging = $factory->createMessaging();
    }

    public function sendNotification($token, $title, $body, array $data = [])
    {
        // تحويل البيانات لنصوص لضمان عدم حدوث TypeError
        $formattedData = array_map(fn($val) => (string)$val, $data);

        $message = CloudMessage::fromArray([
            'token' => (string) $token,
            'notification' => [
                'title' => $title,
                'body'  => $body,
            ],
            'data' => $formattedData,
        ]);

        return $this->messaging->send($message);
    }
}
