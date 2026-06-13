<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class StreakCampaign extends Model
{
    // App\Models\StreakCampaign.php
    public function rewards()
    {
        return $this->hasMany(streakReward::class, 'campaign_id');
    }
}
