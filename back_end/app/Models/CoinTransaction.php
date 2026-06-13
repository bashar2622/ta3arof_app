<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CoinTransaction extends Model
{
    protected $fillable = ['payment_id', 'user_id', 'amount_paid', 'payment_method', 'status', 'receipt_path', 'plan_id', 'rejection_reason'];

    public function plan()
    {

        return $this->belongsTo(CoinPlan::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
