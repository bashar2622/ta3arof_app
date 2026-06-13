<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UserOffer extends Model
{
    protected $fillable = ['offer_id', 'user_id', 'claimed_count'];
}
