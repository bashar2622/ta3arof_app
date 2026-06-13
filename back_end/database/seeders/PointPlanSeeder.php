<?php

namespace Database\Seeders;

use App\Models\PointPlan;
use Carbon\Carbon;
use Illuminate\Database\Seeder;

class PointPlanSeeder extends Seeder
{
    public function run()
    {
        $plans = [
            [
                'name' => 'تحويل بسيط',
                'points_amount' => 1000, // 100 عملة تعطي 1000 نقطة
                'coins_cost' => 100,
            ],
            [
                'name' => 'تحويل قياسي ✨',
                'points_amount' => 5000,
                'coins_cost' => 500,
                'bonus_points' => 1000, // بونص لفترة محدودة
                'bonus_ends_at' => Carbon::now()->addDays(7),
            ],
            [
                'name' => 'تحويل ضخم 🔥',
                'points_amount' => 12000,
                'coins_cost' => 1000,
                'bonus_points' => 5000, // بونص تشجيعي كبير
                'bonus_ends_at' => Carbon::now()->addDays(7),
            ],
        ];

        foreach ($plans as $plan) {
            PointPlan::updateOrCreate(['name' => $plan['name']], $plan);
        }
    }
}
