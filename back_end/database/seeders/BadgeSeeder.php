<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Badge;

class BadgeSeeder extends Seeder
{
    public function run(): void
    {
        $badges = [
            'achievement_badges',
            'verification_badges',
            'lifestyle_badges',
            'education_career_badges',
            'relationship_badges',
            'interests_badges'


        ];
        foreach ($badges as $badgesName) {
            Badge::create(['name' => $badgesName]);
        }
    }
}
