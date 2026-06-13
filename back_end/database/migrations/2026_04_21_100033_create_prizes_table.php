<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('prizes', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // اسم الجائزة (مثلاً: VIP يوم، تميز ساعة)
            $table->string('description')->nullable();
            $table->integer('value'); // القيمة الرقمية (مثلاً: 50 للمقاط، 1 للـ VIP)
            $table->enum('type', ['gift', 'nothing', 'badge', 'coins', 'points', 'boost', 'frame', 'see_likes', 'stealth', 'vip', 'super_like', 'streak_freeze', 'video_reward']);      // 'points' أو 'badge' أو 'gift'
            $table->integer('chance'); // فرصة الظهور في Spin Luck (مثلاً: 100)

            // ✅ الأعمدة الجديدة الخاصة بالمتجر (Store)
            // price_in_points: السعر بالنقاط، قابل للزيادة (Nullable) إذا كانت الجائزة للـ Spin فقط
            $table->integer('price_in_points')->nullable();
            // is_buyable: هل تظهر الجائزة في قسم الاستبدال بالمتجر؟
            $table->boolean('is_buyable')->default(false);

            $table->string('color')->default('0xFFFFFFFF'); // لون افتراضي للأيقونة
            $table->boolean('is_active')->default(true);
            $table->string('icon_url')->nullable(); // مسار الأيقونة الـ 3D
            $table->timestamps();
        });

    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('prizes');
    }
};
