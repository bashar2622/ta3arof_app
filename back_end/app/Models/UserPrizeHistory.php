<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UserPrizeHistory extends Model
{
    protected $fillable = ['type', 'user_id', 'value', 'name'];
}
