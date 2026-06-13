<?php

namespace Database\Seeders;

use App\Models\StreakCampaign;
use App\Models\streakReward;
use Illuminate\Database\Seeder;
use Illuminate\Support\Carbon;

class StreakSeeder extends Seeder
{
    public function run(): void
    {
        // 1. إنشاء حملة الـ Streak (تحدي الدخول اليومي - مستمرة)
        $campaign = StreakCampaign::updateOrCreate(
            ['title' => '🔥 تحدي الدخول اليومي'],
            [
                'days_required' => 30, // الحملة تمتد لشهر كامل
                'start_date' => Carbon::now()->startOfMonth(),
                'end_date' => Carbon::now()->addMonths(12)->endOfMonth(), // مفعّلة لسنة قادمة
                'is_active' => true,
            ]
        );

        // 2. تقسيم المكافآت على مراحل (لضمان بقاء المستخدم)

        // مكافآت المرحلة الأولى (3 أيام)
        streakReward::updateOrCreate(
            ['campaign_id' => $campaign->id, 'day_number' => 3],
            [
                'reward_type' => 'points',
                'value' => 50, // 50 نقطة
            ]
        );

        // مكافآت المرحلة الثانية (الأسبوع الأول - 7 أيام)
        streakReward::updateOrCreate(
            ['campaign_id' => $campaign->id, 'day_number' => 7],
            [
                'reward_type' => 'points',
                'value' => 150, // 150 نقطة (مجموع النقاط يصبح 200)
            ]
        );

        // مكافآت المرحلة الثالثة (نصف الشهر - 15 يوم)
        streakReward::updateOrCreate(
            ['campaign_id' => $campaign->id, 'day_number' => 15],
            [
                'reward_type' => 'premium_feature', // فتح ميزة بريميوم مؤقتاً
                'meta' => json_encode([
                    'feature_key' => 'boost', // ميزة الـ Boost
                    'duration_hours' => 6,   // لمدة 6 ساعات
                    'description' => 'ترقية ملفك الشخصي صامتاً لمدة 6 ساعات',
                ]),
            ]
        );

        // مكافآت المرحلة الرابعة (الشهر الكامل - 30 يوم)
        streakReward::updateOrCreate(
            ['campaign_id' => $campaign->id, 'day_number' => 30],
            [
                'reward_type' => 'badge', // وسام خاص بالملف الشخصي
                'meta' => json_encode([
                    'badge_key' => 'active_user_gold',
                    'badge_name' => 'وسام المستخدم النشط الذهبي',
                    'badge_icon_url' => 'badge_active_gold.png', // تذكر رفع الملف
                ]),
            ]
        );
    }
}
