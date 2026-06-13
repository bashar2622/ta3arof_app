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
        Schema::create('streak_rewards', function (Blueprint $table) {
            $table->id();
            $table->foreignId('campaign_id')->constrained('streak_campaigns')->cascadeOnDelete();
            $table->integer('day_number'); // اليوم (1 - 7 - 10 ...)
            $table->string('reward_type'); // points / premium / badge
            $table->integer('value')->nullable(); // مثلاً 100 نقطة
            $table->string('meta')->nullable(); // JSON لو في تفاصيل إضافية
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('streak_rewards');
    }
};
