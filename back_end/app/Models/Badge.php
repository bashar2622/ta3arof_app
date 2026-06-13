<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Badge extends Model
{
    protected $fillable = [
        'name',
    ];
    public function achievementBadge()
    {
        return $this->hasMany(AchievementBadge::class);
    }
    public function interests()
    {
        return $this->hasMany(AchievementBadge::class);
    }
}
