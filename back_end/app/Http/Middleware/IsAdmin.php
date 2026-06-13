<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;
use App\Traits\ApiResponseTrait;

class IsAdmin
{
    use ApiResponseTrait;

    public function handle(Request $request, Closure $next): Response
    {
        if (Auth::user()?->role !== 'admin') {
            return $this->errorResponse(' لا تملك الصلاحية   ', 422);
        }
        return $next($request);
    }
}
