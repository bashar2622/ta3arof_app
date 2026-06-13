<?php

namespace App\Services\Payments;

class ManualPaymentProvider implements PaymentProviderInterface
{
    public function pay($data)
    {
        // هنا نقوم فقط بحفظ صورة الإيصال وتغيير الحالة لـ Pending
        return [
            'status' => 'pending',
            'message' => 'تم استلام طلبك، بانتظار مراجعة الإيصال.',
        ];
    }

    public function verify($identifier)
    {
        // التحقق اليدوي يتم من قبل الأدمن
    }
}
