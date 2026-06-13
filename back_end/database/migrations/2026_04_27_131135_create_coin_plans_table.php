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
        Schema::create('coin_plans', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // عرض الـ 100 عملة
            $table->integer('coins_amount'); // 100
            $table->decimal('price', 8, 2); // 1.00
            $table->string('currency')->default('USD');
            $table->string('tag')->nullable(); // best_value, popular, limited
            $table->boolean('is_highlighted')->default(false);
            $table->integer('bonus_coins')->default(0); // عدد العملات الإضافية
            $table->timestamp('bonus_ends_at')->nullable(); // وقت انتهاء العرض
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('coin_plans');
    }
};
