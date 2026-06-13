<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class streakReward extends Model
{
    // app/Models/StreakReward.php

    public function campaign()
    {
        // المكافأة تنتمي لحملة واحدة
        return $this->belongsTo(StreakCampaign::class, 'campaign_id');
    }
}
