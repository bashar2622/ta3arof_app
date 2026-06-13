<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UserStreak extends Model
{
    protected $fillable = ['user_id', 'campaign_id', 'current_day', 'last_check_in', 'completed'];
}
