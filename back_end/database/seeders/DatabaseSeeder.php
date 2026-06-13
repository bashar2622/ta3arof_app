<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $this->call(AdminSeeder::class);
        $this->call(BadgeSeeder::class);
        $this->call(InterestSeeder::class);
        $this->call(UserInterestSeeder::class);
        $this->call(AchievementBadgeSeeder::class);
        $this->call(PrizeSeeder::class);
        $this->call(StreakSeeder::class);
        $this->call(CoinPlanSeeder::class);
        $this->call(PointPlanSeeder::class);
        // $this->call(UserOfferSeeder::class);

    }
}
