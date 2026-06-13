<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Filament\Models\Contracts\HasName;
use Filament\Panel;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Support\Carbon;
use Spatie\Permission\Traits\HasRoles;
use Tymon\JWTAuth\Contracts\JWTSubject;

class User extends Authenticatable implements HasName, JWTSubject
{
    use HasFactory, HasRoles, Notifiable;

    public function canAccessPanel(Panel $panel): bool
    {
        // يمكنك لاحقاً تحديد إيميلات معينة فقط للدخول
        return true; // $this->role === 'admin' && $this->status === 'active';
    }

    public function getJWTIdentifier()
    {
        return $this->getKey();
    }

    public function getJWTCustomClaims()
    {
        return [];
    }

    public function getFilamentName(): string
    {
        // نتحقق أولاً إذا كان البروفايل موجوداً لتجنب خطأ null
        return $this->profile?->name ?? $this->email;
    }

    protected $fillable = [
        'email',
        'password',
        'status',
        'is_premium',
        'role',
        'pinned_until',
        'trial_ends_at',
        'failed_login_attempts',
        'last_login_at',
        'is_online',
        'last_seen',
        'fcm_token',
        'plan',
    ];

    protected $hidden = [
        'password',
        'remember_token',
        'email_verified_at',
        'created_at',
        'updated_at',
    ];

    // User.php
    protected $attributes = [
        'role' => 'user',
        'status' => 'active',
        'plan' => 'trial',
        'points' => 0,
    ];

    // وللقيم الديناميكية مثل التواريخ، استخدم الـ Boot method
    protected static function boot()
    {
        parent::boot();
        static::creating(function ($user) {
            if (empty($user->trial_ends_at)) {
                $user->trial_ends_at = now()->addHours(2);
            }

        });
    }

    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
            'pinned_until' => 'datetime',
            'last_login_at' => 'datetime',
            'is_online' => 'boolean',
            'last_seen' => 'timestamp',
            'trial_ends_at' => 'timestamp',

        ];
    }

    public function profile()
    {
        return $this->hasOne(Profile::class);
    }
    // =====================
    // PINNED LOGIC
    // =====================

    public function isPinned(): bool
    {
        return $this->pinned_until !== null
            && $this->pinned_until->isFuture();
    }

    public function isBlocked(): bool
    {
        return $this->status == 'blocked';
    }

    public function pinnedRemainingSeconds(): ?int
    {
        return $this->isPinned()
            ? now()->diffInSeconds($this->pinned_until)
            : null;
    }

    public function pinnedRemainingHuman(): ?string
    {
        return $this->isPinned()
            ? now()->diffForHumans($this->pinned_until, [
                'syntax' => Carbon::DIFF_ABSOLUTE,
                'short' => true,
            ])
            : null;
    }

    public function getUserPercent($user)
    {
        $completion = 0;

        if ($user->name && $user->gender && $user->birthdate) {
            $completion += 10;
        }
        if ($user->avatar) {
            $completion += 10;
        }
        if ($user->interests()->count() > 0) {
            $completion += 10;
        }
        if ($user->bio) {
            $completion += 10;
        }
        // question 10
        // premium 15
        if ($user->extra_info) {
            $completion += 15;
        }
        if ($user->is_verified) {
            $completion += 15;
        }

        return $completion;
    }

    public function interests()
    {
        return $this->belongsToMany(Interest::class, 'user_interests', 'user_id', 'interest_id');
    }

    public function achievementBadges()
    {
        return $this->belongsToMany(AchievementBadge::class, 'user_achievement_badges', 'user_id', 'achievement_badge_id');
    }

    public function routeNotificationForFcm()
    {
        return $this->fcm_token; // هذا هو الحقل في قاعدة بياناتك
    }

    // --- علاقات الإعجابات (ترجع كائنات User) ---

    // من الذين أعجبت بهم أنا؟
    public function likesSent()
    {
        return $this->belongsToMany(User::class, 'likes', 'user_id', 'liked_user_id')
            ->withPivot('is_liked', 'created_at');
    }

    // من الذين أعجبوا بي؟
    public function likedBy()
    {
        return $this->belongsToMany(User::class, 'likes', 'liked_user_id', 'user_id')
            ->withPivot('is_liked', 'created_at');
    }

    // الأشخاص الذين أعجبت أنا بهم
    public function followingLikes()
    {
        return $this->hasMany(Like::class, 'user_id');
    }

    // الأشخاص الذين أعجبوا بي (أنا الطرف المستهدف)
    public function followerLikes()
    {
        return $this->hasMany(Like::class, 'liked_user_id');
    }

    // --- علاقات الزيارات (ترجع كائنات User) ---

    // الأشخاص الذين زاروا بروفايلي
    // public function profileVisitors()
    // {
    //     return $this->belongsToMany(User::class, 'visits', 'visited_id', 'visitor_id')
    //         ->withPivot('last_visited_at')
    //         ->orderByPivot('last_visited_at', 'desc');
    // }
    // الأشخاص الذين زرتهم أنا
    public function myVisits()
    {
        return $this->hasMany(Visit::class, 'visitor_id');
    }

    // الأشخاص الذين زاروا بروفايلي
    public function profileVisitors()
    {
        return $this->hasMany(Visit::class, 'visited_id');
    }

    // --- علاقات الإشعارات (ترجع كائنات UserNotifications) ---

    // public function notifications()
    // {
    //     return $this->hasMany(UserNotifications::class, 'user_id')->latest();
    // }
    // public function connections()
    // {
    //     return $this->hasMany(UserNotifications::class, 'sender_id')->latest();
    // }
    // public function messages()
    // {
    //     return $this->hasMany(UserNotifications::class, 'sender_id')->latest();
    // }
    public function blockedUsers()
    {
        return $this->hasMany(Block::class, 'blocker_id');
        // return $this->belongsToMany(User::class, 'blocks', 'blocker_id', 'blocked_id');
    }
    // app/Models/User.php

    public function streaks()
    {
        return $this->hasMany(UserStreak::class);
    }

    public function wallet()
    {
        return $this->hasOne(Wallet::class);
    }

    public function offers()
    {
        return $this->belongsToMany(Offer::class, 'user_offers')
            ->withPivot('claimed_count')
            ->withTimestamps();
    }

    public function grantReward(string $type, int $value = 0, array $extra = [])
    {
        switch ($type) {
            case 'coins':
                // add coins to wallet
                $this->wallet()->increment('coins', $value);
                break;

            case 'points':
                $this->wallet()->increment('points', $value);
                break;

            case 'boost':
                // $extra['hours'] expected
                $hours = $extra['hours'] ?? 1;
                $this->profile()->update([
                    'boosted_until' => now()->addHours($hours),
                ]);
                break;

            case 'frame':
                $this->profile()->update([
                    'frame_id' => $extra['frame_id'] ?? null,
                ]);
                break;

            case 'see_likes':
                $this->profile()->update([
                    'can_see_likes' => true,
                    'see_likes_until' => now()->addDays($extra['days'] ?? 1),
                ]);
                break;

            case 'streak_freeze':
                $this->profile()->increment('streak_freezes', $value);
                break;

            case 'vip':
                $this->profile()->update([
                    'vip_until' => now()->addDays($extra['days'] ?? 1),
                ]);
                break;

            case 'super_like':
                $this->profile()->increment('super_likes', $value);
                break;

            case 'badge':
                // $extra['badge_id'] expected
                $this->badges()->attach($extra['badge_id']);
                break;

            case 'gift':
                // maybe just trigger notification
                break;

            case 'nothing':
                // do nothing
                break;

            default:
                throw new \Exception("Unknown reward type: {$type}");
        }

        // Optional: log the reward
        // RewardLog::create([...]);
    }
}
