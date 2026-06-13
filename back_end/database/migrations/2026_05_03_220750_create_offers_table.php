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
        Schema::create('offers', function (Blueprint $table) {
            $table->id();

            $table->string('title'); // عرض خاص!
            $table->string('subtitle')->nullable();

            $table->string('image'); // صورة الكرت

            $table->enum('type', [
                'coins',
                'points',
                'video_reward',
                'discount',
            ]);

            $table->boolean('available_video')->default(false);
            $table->integer('value')->nullable(); // عدد العملات أو النقاط

            $table->integer('price')->nullable(); // السعر لو كان شراء

            $table->integer('max_claims')->default(1); // كم مرة يقدر المستخدم يستفيد

            $table->dateTime('start_at');
            $table->dateTime('end_at');

            $table->boolean('is_active')->default(true);

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('offers');
    }
};
