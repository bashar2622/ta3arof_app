<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\AchievementBadge;

class AchievementBadgeSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $badges = [
            'identity_verified',
            'phone_verified',
            'top_user',

            'highly_liked',
            'night_owl',
            'early_bird',

            'golden_member',
            'pioneer_member',
            'supporter',

            'serious seeker',
            'social_star'


        ];
        foreach ($badges as $badgesName) {
            AchievementBadge::create(['name' => $badgesName, 'badge_id' => 1]);
        }
    }
}
