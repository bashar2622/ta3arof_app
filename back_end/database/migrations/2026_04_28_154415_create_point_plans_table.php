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
        Schema::create('point_plans', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // عرض الـ 100 عملة
            $table->integer('points_amount'); // 100
            $table->integer('coins_cost');
            $table->integer('bonus_points')->default(0); // عدد العملات الإضافية
            $table->timestamp('bonus_ends_at')->nullable(); // وقت انتهاء العرض
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('point_plans');
    }
};
