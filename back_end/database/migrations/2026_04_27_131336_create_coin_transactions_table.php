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
        Schema::create('coin_transactions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('plan_id')->nullable()->constrained('coin_plans');
            $table->decimal('amount_paid', 8, 2);
            $table->string('payment_method'); // 'manual', 'google_play', 'stripe'
            $table->string('payment_id')->nullable(); // معرّف العملية الخارجي
            $table->string('status')->default('pending'); // 'pending', 'completed', 'failed'
            $table->string('rejection_reason')->nullable();
            $table->integer('bonus_offered')->default(0);
            $table->string('receipt_path')->nullable(); // لصورة الإيصال في الدفع اليدوي
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('coin_transactions');
    }
};
