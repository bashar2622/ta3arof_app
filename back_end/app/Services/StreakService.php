<?php

namespace App\Services;

use App\Models\StreakCampaign;
use App\Models\StreakReward;
use App\Models\UserStreak;

class StreakService
{
    public function checkIn($user)
    {
        if (! $user) {
            return null;
        }

        $campaign = StreakCampaign::where('is_active', true)
            ->whereDate('start_date', '<=', now())
            ->whereDate('end_date', '>=', now())
            ->first();

        if (! $campaign) {
            return null;
        }

        $streak = UserStreak::firstOrCreate([
            'user_id' => $user->id,
            'campaign_id' => $campaign->id,
        ]);

        // ✅ already checked today
        if ($streak->last_check_in == now()->toDateString()) {
            return [
                'streak' => $streak,
                'campaign' => $campaign,
                'reward' => null,
            ];
        }

        if ($streak->last_check_in &&
            now()->diffInDays($streak->last_check_in) > 1) {
            $streak->current_day = 0;
        }

        $streak->current_day++;
        $streak->last_check_in = now();

        $reward = StreakReward::where('campaign_id', $campaign->id)
            ->where('day_number', $streak->current_day)
            ->first();

        if ($reward) {
            $this->applyReward($user, $reward);
        }

        if ($streak->current_day >= $campaign->days_required) {
            $streak->completed = true;
        }

        $streak->save();

        return [
            'streak' => $streak,
            'campaign' => $campaign,
            'reward' => $reward,
        ];
    }

    private function applyReward($user, $reward)
    {
        switch ($reward->reward_type) {
            case 'points':
                $user->increment('points', $reward->value);
                break;

            case 'premium':
                $user->update(['is_premium' => true]);
                break;

            case 'boost':
                $user->increment('boosts', $reward->value);
                break;
        }
    }

    // داخل StreakService.php

    public function getStreak($user)
    {
        $campaign = StreakCampaign::with('rewards') // جلب الجوائز المرتبطة
            ->where('is_active', true)
            ->whereDate('start_date', '<=', now())
            ->whereDate('end_date', '>=', now())
            ->first();

        if (! $campaign) {
            return null;
        }

        $streak = UserStreak::where('user_id', $user->id)
            ->where('campaign_id', $campaign->id)
            ->first();

        return [
            'current_day' => (int) ($streak?->current_day ?? 0),
            'total_days' => (int) $campaign->days_required,
            'last_check_in' => $streak?->last_check_in,
            'can_check_in' => ($streak?->last_check_in != now()->toDateString()) && ! ($streak?->completed ?? false),
            'rewards' => $campaign->rewards,
            'is_completed' => (bool) ($streak?->completed ?? false),
        ];
    }
}
