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
        Schema::create('streak_campaigns', function (Blueprint $table) {
            $table->id();
            $table->string('title'); // اسم الحملة (🔥 تحدي الأسبوع)
            $table->integer('days_required'); // عدد الأيام المطلوبة (مثلاً 7)
            $table->date('start_date');
            $table->date('end_date');
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('streak_campaigns');
    }
};
