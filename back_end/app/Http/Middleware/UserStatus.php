<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use App\Traits\ApiResponseTrait;
use Illuminate\Support\Facades\Auth;

class UserStatus
{
    use ApiResponseTrait;

    public function handle(Request $request, Closure $next)
    {
        if (!$request->is('api/*')) {
            return $next($request);
        }

        $user = Auth::user();

        if (!$user) {
            return $this->errorResponse(__('auth.Unauthenticated'), 401);
        }

        // 🔴 حظر دائم
        if ($user->status === 'blocked') {
            Auth::logout();
            return $this->errorResponse(
                'Account blocked by admin',
                403
            );
        }

        // 🟠 حظر مؤقت
        if (
            $user->status === 'pinned' &&
            $user->pinned_until &&
            now()->lt($user->pinned_until)
        ) {
            Auth::logout();

            return $this->errorResponse([
                'message' => 'Account temporarily blocked',
                'remaining_seconds' => $user->pinnedRemainingSeconds(),
                'remaining_human' => $user->pinnedRemainingHuman(),
            ], 423);
        }

        // ⏳ انتهاء الحظر المؤقت
        if (
            $user->status === 'pinned' &&
            $user->pinned_until &&
            now()->gte($user->pinned_until)
        ) {
            $user->update([
                'status' => 'active',
                'pinned_until' => null,
            ]);
        }

        return $next($request);
    }
}
