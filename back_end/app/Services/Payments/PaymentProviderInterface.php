<?php

namespace App\Services\Payments;

interface PaymentProviderInterface
{
    public function pay($data);

    public function verify($identifier);
}
