<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Offer extends Model
{
    public function users()
    {
        return $this->belongsToMany(User::class, 'user_offers')
            ->withPivot('claimed_count')
            ->withTimestamps();
    }
}
