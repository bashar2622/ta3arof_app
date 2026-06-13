<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CoinPlan extends Model
{
    protected $fillable = ['name', 'coins_amount', 'price', 'currency'];
}
