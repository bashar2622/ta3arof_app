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
        Schema::create('connections', function (Blueprint $table) {
            $table->id();
            $table->foreignId('sender_id')->constrained('users')->onDelete('cascade');
            $table->foreignId('receiver_id')->constrained('users')->onDelete('cascade');

            // الحالة:
            // pending: أرسل "سلام تعارف" وينتظر الرد.
            // accepted: رد الطرف الآخر وفتح الشات.
            // blocked: أحدهما قام بحظر الآخر.
            $table->enum('status', ['pending', 'accepted', 'blocked'])->default('pending');

            $table->integer('common_interests_count')->default(0); // لتوثيق الاهتمامات لحظة الإرسال

            // تخزين آخر رسالة لعرضها في قائمة المحادثات (Chat List)
            $table->unsignedBigInteger('last_message_id')->nullable();
            // توقيت آخر نشاط لترتيب المحادثات من الأحدث للأقدم
            $table->timestamp('last_activity_at')->useCurrent();
            $table->timestamps();

            // منع إرسال أكثر من طلب تعارف بين نفس الشخصين
            $table->unique(['sender_id', 'receiver_id']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('connections');
    }
};
