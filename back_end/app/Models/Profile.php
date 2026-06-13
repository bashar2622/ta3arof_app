<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;

class Profile extends Model
{
    protected $fillable = [
        'bio',
        'user_id',
        'avatar',
        'birthdate',
        'name',
        'profile_step',
        'country',
        'city',
        'country_code',
        'lat',
        'long',
        'identifier',
        'coins', 'points',
        'boosted_until',
        'stealth_until',
        'see_likes_until',
        'vip_until',
    ];

    protected $casts = [
        'profile_step' => 'integer',
        'created_at' => 'timestamp',
        'boosted_until' => 'datetime',
        'stealth_until' => 'datetime',
        'see_likes_until' => 'datetime',
        'vip_until' => 'datetime',
    ];

    // ، بمجرد كتابة دالة تبدأ بكلمة set وتنتهي بكلمة Attribute (مثل setNameAttribute) داخل الموديل، فإن لارافيل يستدعيها تلقائياً دون أن تحتاج لمناداتها بنفسك.
    public function setNameAttribute($value)
    {
        // 1. إزالة الفراغات الزائدة
        $cleanName = trim($value);

        // 2. تقسيم الاسم إلى كلمات
        $words = explode(' ', $cleanName);

        // 3. أخذ أول كلمتين فقط ودمجهما
        $shortName = implode(' ', array_slice($words, 0, 2));

        $this->attributes['name'] = $shortName;
    }

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($profile) {
            // توليد الـ Unique ID (كودك الحالي)
            do {
                $uniqueId = 'USER-'.strtoupper(Str::password(6, letters: true, numbers: true, symbols: false, spaces: false));
            } while (Profile::where('identifier', $uniqueId)->exists());
            $profile->identifier = $uniqueId;
        });
    }

    public function calculateProfileStep(): int
    {
        // الخطوة 0: البيانات الأساسية (يجب توفر الجميع)
        if (empty($this->name) || empty($this->gender) || empty($this->birthdate)) {
            return 0;
        }

        // الخطوة 1: السيرة الذاتية والصورة
        // نصيحة: إذا كانت الـ Bio اختيارية لا تضعها هنا، أما إذا كانت إلزامية فاتركها
        if (empty($this->bio) || empty($this->avatar)) {
            return 1;
        }

        // الخطوة 2: الاهتمامات
        if (Auth::user()->interests()->count() === 0) {
            return 2;
        }
        if (
            empty($this->country) || empty($this->lat) || empty($this->long) || empty($this->city)
            || empty($this->country_code)
        ) {
            return 3;
        }

        // الخطوة 3: مكتمل
        return 4;
    }

    public function user()
    {

        return $this->belongsTo(User::class);
    }
}
