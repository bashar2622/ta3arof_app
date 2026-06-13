<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Auth;

class UpdateLastSeen
{
    // app/Http/Middleware/UpdateLastSeen.php
    public function handle($request, Closure $next)
    {
        if (Auth::check()) {
            Auth::user()->update([
                'last_seen' => now(),
                'is_online' => true
            ]);
        }
        return $next($request);
    }
}
