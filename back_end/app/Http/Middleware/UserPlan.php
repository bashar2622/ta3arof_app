<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class UserPlan
{
    public function handle(Request $request, Closure $next, $cost)
    {
        $user = $request->user();

        if ($user->plan === 'trial' && $user->trial_ends_at && now()->isAfter($user->trial_ends_at)) {
            $user->update(['plan' => 'free']); // تحويله فوراً لـ free في قاعدة البيانات
        }

        if ($user->plan === 'premium' || $user->plan === 'trial') {
            return $next($request);
        }

        // 2. إذا مو بريميوم، شيك على النقاط
        if ($user->points >= $cost) {
            $user->decrement('points', $cost); // اخصم النقاط
            return $next($request);
        }

        return response()->json(['message' => 'يرجى شحن النقاط أو الاشتراك في البريميوم'], 402);
    }
}
