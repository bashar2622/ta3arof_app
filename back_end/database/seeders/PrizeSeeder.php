<?php

namespace Database\Seeders;

use App\Models\Prize;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class PrizeSeeder extends Seeder
{
    // public function run()
    // {
    //     $prizes = [
    //         // جوائز النقاط (شائعة)
    //         ['name' => '10 نقاط', 'type' => 'points', 'value' => 10, 'chance' => 150, 'color' => '0ffFF9800','icon_url'=>'rocket.png'],
    //         ['name' => '50 نقطة', 'type' => 'points', 'value' => 50, 'chance' => 100, 'color' => '0ffFB8C00'],
    //         ['name' => '100 نقطة', 'type' => 'points', 'value' => 100, 'chance' => 50, 'color' => '0ffF57C00'],

    //         // جوائز العملات (coins)
    //         ['name' => '5 عملات', 'type' => 'coins', 'value' => 5, 'chance' => 80, 'color' => '0ffFFC107'],
    //         ['name' => '20 عملة', 'type' => 'coins', 'value' => 20, 'chance' => 30, 'color' => '0ffFFB300'],

    //         // جوائز التميز والظهور (Boost)
    //         ['name' => 'تميز ساعة', 'type' => 'boost', 'value' => 60, 'chance' => 40, 'color' => '0ffE91E63'],
    //         ['name' => 'تميز 6 ساعات', 'type' => 'boost', 'value' => 360, 'chance' => 20, 'color' => '0ffD81B60'],
    //         ['name' => 'تميز يوم كامل', 'type' => 'boost', 'value' => 1440, 'chance' => 5, 'color' => '0ffC2185B'],

    //         // جوائز الأدوات (Tools)
    //         ['name' => 'تجميد السلسلة', 'type' => 'streak_freeze', 'value' => 1, 'chance' => 60, 'color' => '0ff2196F3'],
    //         ['name' => 'لايك فائق', 'type' => 'super_like', 'value' => 1, 'chance' => 70, 'color' => '0ff03A9F4'],

    //         // جوائز الخصوصية
    //         ['name' => 'وضع التخفي (ساعة)', 'type' => 'stealth', 'value' => 60, 'chance' => 30, 'color' => '0ff607D8B'],
    //         ['name' => 'كاشف المعجبين (يوم)', 'type' => 'see_likes', 'value' => 1, 'chance' => 15, 'color' => '0ff4CAF50'],

    //         // جوائز المظهر (بتحط ID الإطار أو الوسام هون)
    //         ['name' => 'إطار فضي', 'type' => 'frame', 'value' => 1, 'chance' => 10, 'color' => '0ff9E9E9E'],
    //         ['name' => 'إطار ذهبي', 'type' => 'frame', 'value' => 2, 'chance' => 3, 'color' => '0ffFFD700'],
    //         ['name' => 'وسام المحظوظ', 'type' => 'badge', 'value' => 1, 'chance' => 20, 'color' => '0ff9C27B0'],

    //         // جوائز العضوية
    //         ['name' => 'VIP (يوم)', 'type' => 'vip', 'value' => 1, 'chance' => 5, 'color' => '0ff8E24AA'],

    //         // حظ أوفر (عشان اللعبة تكون واقعية)
    //         ['name' => 'حظ أوفر غداً', 'type' => 'nothing', 'value' => 0, 'chance' => 200, 'color' => '0ffBDBDBD'],
    //     ];

    //     foreach ($prizes as $prize) {
    //         DB::table('prizes')->insert(array_merge($prize, [
    //             'is_active' => true,
    //             'created_at' => now(),
    //             'updated_at' => now(),
    //         ]));
    public function run(): void
    {
        // [اسم الجائزة, القيمة, النوع, الفرصة (Spin), السعر (Points), متاح للشراء؟, الأيقونة]
        // Define prizes with Arabic descriptions and corresponding features
        $prizes = [
            // Points (نقاط)
            ['نقاط 10', 10, 'points', 150, 0,  false, 'points.png', 'تتيح لك جمع النقاط التي يمكنك استبدالها بمزايا أو عملات داخل التطبيق.'],
            ['نقطة 50', 50, 'points', 100, 0, false, 'points.png', 'نقاط إضافية لفتح ميزات جديدة أو خصومات.'],
            ['نقطة 100', 100, 'points', 50, 0, false, 'points.png', 'نقاط كافية للحصول على العديد من المزايا داخل التطبيق.'],

            // Coins (عملات)
            ['عملات 5', 5, 'coins', 80, 0,  false, 'coins.png', 'عملة واحدة يمكن استخدامها في شراء ميزات محددة داخل التطبيق.'],
            ['عملة 20', 20, 'coins', 30, 0,  false, 'coins.png', 'عملات يمكنك استخدامها لشراء خدمات حصرية أو تميز الملف الشخصي.'],

            // Profile Boosts (ميزات تعزيز الملف الشخصي)
            ['تميز ساعة', 1, 'boost', 40, 200, true, 'rocket.png', 'ميزة تميزك لمدة ساعة كاملة، مما يزيد من ظهور ملفك الشخصي.'],
            ['تميز 6 ساعات', 6, 'boost', 20, 1000, true, 'rocket.png', 'ميزة تميزك لمدة 6 ساعات، تتيح لك تفاعل أكبر مع الآخرين.'],
            ['تميز يوم كامل', 24, 'boost', 5, 2500, true, 'rocket.png', 'تميزك طوال اليوم لزيادة ظهور ملفك.'],

            // Chat and Account Features (ميزات الدردشة والحساب)
            ['تجمد الليلة', 1, 'streak_freeze', 60, 300, true, 'streak_freeze.png', 'تجميد streak لإيقاف العد اليومي.'],
            ['لايك فائق', 1, 'super_like', 70, 400, true, 'super_like.png', 'إعجاب فائق لزيادة تفاعل الآخرين معك.'],
            ['وضع التخفي (ساعة)', 1, 'stealth', 30, 800, true, 'stealth_1h.png', 'وضع التخفي لساعة، لا يستطيع الآخرون رؤية تفاعلاتك.'],
            ['كاشف المعجبين (يوم)', 1, 'see_likes', 15, 2000, true, 'see_likes_1d.png', 'كشف الأشخاص الذين أعجبوا بملفك لمدة يوم كامل.'],

            // Profile Decoration (تجميل الملف الشخصي)
            ['إطار فضي', 1, 'frame', 10, 500, true, 'frame_silver.png', 'إطار فضي لملفك الشخصي ليظهر بشكل جذاب.'],
            ['إطار ذهبي', 2, 'frame', 3, 1000, true, 'frame_gold.png', 'إطار ذهبي أنيق يزيد من تميز ملفك الشخصي.'],
            ['وسام المحظوظ', 1, 'badge', 20, 1500, true, 'badge_lucky.png', 'وسام المحظوظ لإظهار تميزك بين المستخدمين.'],

            // Premium Accounts (حسابات البريميوم)
            ['VIP (يوم)', 1, 'vip', 5, 3000, true, 'vip.png', 'عضوية VIP ليوم واحد مع مزايا حصرية.'],

            // No purchase (Spin only) (لا شيء - دوران فقط)
            ['حظ أوفر غداً', 0, 'nothing', 200, 0, false, null, 'فرصة للفوز بمزايا إضافية غداً.'],
        ];

        foreach ($prizes as $prizeData) {
            Prize::updateOrCreate(
                ['name' => $prizeData[0]], // مفتاح البحث لتجنب التكرار
                [
                    'value' => $prizeData[1],
                    'type' => $prizeData[2],
                    'chance' => $prizeData[3],
                    'price_in_points' => $prizeData[4],
                    'is_buyable' => $prizeData[5],
                    'icon_url' => $prizeData[6],
                    'description' => $prizeData[7],
                    'is_active' => true,
                    'color' => '0xFFFFFFFF', // لون افتراضي أبيض، يمكنك تخصيصه
                ]
            );
        }
    }
}
