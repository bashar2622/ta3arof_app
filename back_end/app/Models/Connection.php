<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Connection extends Model
{
    protected $fillable = [
        'sender_id',
        'receiver_id',
        'status',
        'common_interests_count',
        'last_message_id',
        'last_activity_at'
    ];

    // توضيح أن هذا العمود هو تاريخ لتسهيل التعامل معه
    protected $casts = [
        'last_activity_at' => 'datetime',
    ];

    // العلاقة مع مرسل الطلب
    public function sender(): BelongsTo
    {
        return $this->belongsTo(User::class, 'sender_id');
    }

    // العلاقة مع مستقبل الطلب
    public function receiver(): BelongsTo
    {
        return $this->belongsTo(User::class, 'receiver_id');
    }

    // جلب كل الرسائل الخاصة بهذا التعارف
    public function messages(): HasMany
    {
        return $this->hasMany(Message::class);
    }

    // جلب آخر رسالة فقط (لعرضها في القائمة الرئيسية للشات)
    public function lastMessage(): BelongsTo
    {
        return $this->belongsTo(Message::class, 'last_message_id');
    }
}
