<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Like extends Model
{
    protected $fillable = [
        'is_liked',
        'user_id',
        'liked_user_id'
    ];
    // الشخص الذي قام بالضغط على زر الإعجاب
    public function sender()
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    // الشخص الذي استقبل الإعجاب
    public function receiver()
    {
        return $this->belongsTo(User::class, 'liked_user_id');
    }
}
