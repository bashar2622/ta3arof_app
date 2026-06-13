<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class SetLanguage
{
    public function handle(Request $request, Closure $next)
    {
        // الحصول على اللغة، إذا لم توجد نستخدم 'en'
        $lang = $request->header('Accept-Language');

        if ($lang && in_array($lang, ['ar', 'en'])) {
            app()->setLocale($lang);
        } else {
            app()->setLocale('en'); // اللغة الافتراضية
        }

        return $next($request);
    }
}
