<?php

namespace Database\Seeders;

use App\Models\Offer;
use Illuminate\Database\Seeder;
use Illuminate\Support\Carbon;

class OfferSeeder extends Seeder
{
    public function run()
    {
        // 1. عرض العملات المجانية (عبر مشاهدة فيديو)
        Offer::create([
            'title' => 'هدية سريعة! 🎁',
            'subtitle' => 'شاهد فيديو واحصل على عملات مجانية',
            'image' => 'video_reward_banner.png',
            'type' => 'video_reward',
            'value' => 50, // يعطي 50 عملة
            'price' => 0,
            'max_claims' => 5, // يمكنه المشاهدة 5 مرات يومياً مثلاً
            'start_at' => Carbon::now(),
            'end_at' => Carbon::now()->addDays(2),
            'is_active' => true,
        ]);

        // 2. عرض شراء نقاط VIP بخصم (Discount)
        Offer::create([
            'title' => 'باقة البداية القوية 🚀',
            'subtitle' => 'احصل على 1000 نقطة بنصف السعر لفترة محدودة',
            'image' => 'mega_discount_points.png',
            'type' => 'discount',
            'value' => 1000,
            'price' => 5, // مثلاً 5 دولار بدلاً من 10
            'max_claims' => 1, // عرض لمرة واحدة فقط لكل مستخدم
            'start_at' => Carbon::now(),
            'end_at' => Carbon::now()->addDays(2), // عرض مؤقت لمدة أسبوع
            'is_active' => true,
        ]);

        // 3. عرض شحن عملات (Coins Bundle)
        Offer::create([
            'title' => 'كن مميزاً الآن 💎',
            'subtitle' => 'اشحن 500 عملة واستمتع بميزات الإرسال اللامحدود',
            'image' => 'coins_bundle_gold.png',
            'type' => 'coins',
            'value' => 500,
            'price' => 15,
            'max_claims' => 10,
            'start_at' => Carbon::now(),
            'end_at' => Carbon::now()->addDays(2),
            'is_active' => true,
        ]);
    }
}
