<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Visit extends Model
{
    // الحقول المسموح بتعبئتها
    protected $fillable = [
        'visitor_id',
        'visited_id',
        'last_visited_at',
    ];

    protected $casts = [
        'last_visited_at' => 'datetime',
    ];

    // الزائر (المستخدم الذي قام بالزيارة)
    public function visitor(): BelongsTo
    {
        return $this->belongsTo(User::class, 'visitor_id');
    }

    // المزور (صاحب البروفايل)
    public function visited(): BelongsTo
    {
        return $this->belongsTo(User::class, 'visited_id');
    }
}
