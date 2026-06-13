<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Block extends Model
{
    protected $fillable = ['blocked_id', 'blocker_id'];

    // الشخص الذي تم حظره
    public function blockedUser()
    {
        return $this->belongsTo(User::class, 'blocked_id');
    }

    // الشخص الذي قام بالحظـر
    public function blocker()
    {
        return $this->belongsTo(User::class, 'blocker_id');
    }
}
