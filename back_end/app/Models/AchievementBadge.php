<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AchievementBadge extends Model
{
    protected $fillable = [
        'name',
    ];

    public function users()
    {
        return $this->belongsToMany(User::class, 'user_achievement_badges', 'achievement_badge_id', 'user_id');
    }

    public function badge()
    {
        return $this->belongsTo(Badge::class);
    }
}
