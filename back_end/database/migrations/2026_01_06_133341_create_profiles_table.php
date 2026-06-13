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
        Schema::create('profiles', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('user_id')->unique();
            $table->string('name')->nullable();
            $table->date('birthdate')->nullable();
            $table->enum('gender', ['male', 'female'])->default('male');
            $table->text('bio')->nullable();
            $table->string('avatar')->nullable();
            $table->string('country')->nullable();
            $table->string('city')->nullable();
            $table->string('identifier')->unique();

            // العملات والمكافآت
            $table->integer('points')->default(0);
            $table->integer('coins')->default(0);
            $table->integer('streak_freezes')->default(0); // رصيد تجميد السلسلة
            $table->integer('super_likes_count')->default(0);

            // الميزات الزمنية (Timestamps)
            // أضف هذه الحقول داخل الـ Migration الخاص بالـ profiles
            $table->timestamp('stealth_until')->nullable(); // وضع التخفي (متى ينتهي)
            $table->timestamp('see_likes_until')->nullable(); // رؤية من أعجب بي (متى تنتهي)
            $table->timestamp('vip_until')->nullable(); // عضوية VIP (متى تنتهي)
            $table->timestamp('boosted_until')->nullable();

            // الإحصائيات والرتب

            // إذا أردت أنواعاً مختلفة من التميز (ذهبي، فضي...)
            $table->string('profile_tier')->default('normal');
            $table->unsignedSmallInteger('profile_step')->default(0);

            // الموقع الجغرافي
            $table->string('country_code', 5)->nullable();
            $table->decimal('lat', 10, 8)->default(0.0);
            $table->decimal('long', 11, 8)->default(0.0);

            $table->timestamps();
            $table->foreign('user_id')->references('id')->on('users')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('profiles');
    }
};
