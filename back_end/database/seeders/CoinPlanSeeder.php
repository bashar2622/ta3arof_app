<?php

namespace Database\Seeders;

use App\Models\CoinPlan;
use Carbon\Carbon;
use Illuminate\Database\Seeder;

class CoinPlanSeeder extends Seeder
{
    public function run()
    {
        $plans = [
            [
                'name' => 'حزمة المبتدئين',
                'coins_amount' => 100,
                'price' => 0.99,
                'bonus_coins' => 0,
                'bonus_ends_at' => null,
            ],
            [
                'name' => 'الحزمة الأكثر شيوعاً 🔥',
                'coins_amount' => 500,
                'price' => 4.99,
                'bonus_coins' => 150, // بونص محدود
                'bonus_ends_at' => Carbon::now()->addDays(7), // ينتهي بعد أسبوع
                'is_highlighted' => true,
            ],
            [
                'name' => 'حزمة المحترفين 🚀',
                'coins_amount' => 2000,
                'price' => 19.99,
                'bonus_coins' => 1000, // بونص ضخم جداً
                'bonus_ends_at' => Carbon::now()->addDays(3), // عرض سريع ينتهي بعد 3 أيام
            ],
        ];

        foreach ($plans as $plan) {
            CoinPlan::updateOrCreate(['name' => $plan['name']], $plan);
        }
    }
}
