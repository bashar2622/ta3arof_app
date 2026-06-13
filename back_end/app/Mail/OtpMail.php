<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class OtpMail extends Mailable implements ShouldQueue
{
    use Queueable, SerializesModels;
    public $otp;
    public $tries = 3; // سيحاول الإرسال 3 مرات قبل أن يستسلم
    public $backoff = 30; // سينتظر 30 ثانية بين كل محاولة

    public function __construct($otp)
    {
        $this->otp = $otp;
    }

    public function content(): Content
    {
        return new Content(
            view: 'emails.otp', // سننشئ هذه الصفحة الآن
        );
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'Otp Mail',
        );
    }


    /**
     * Get the attachments for the message.
     *
     * @return array<int, Attachment>
     */
    public function attachments(): array
    {
        return [];
    }
}
