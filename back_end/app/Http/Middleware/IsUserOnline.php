<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Log;

class IsUserOnline
{

    public function handle($request, Closure $next)
    {
        if ($user = $request->user()) {
            $cacheKey = 'last_seen_update_' . $user->id;

            // إذا لم يكن هناك "مؤقت" في الكاش، فهذا يعني أنه حان وقت التحديث
            if (!Cache::has($cacheKey)) {
                $user->update(['last_seen' => now()->utc]);
                // نضع مؤقت في الكاش لمدة 5 دقائق لضمان عدم التحديث مرة أخرى قبل مرور هذا الوقت
                Cache::put($cacheKey, true, now()->addMinutes(5));
                Log::info("User  $user->id last seen :" . now());
            }
        }

        return $next($request);
    }
}
