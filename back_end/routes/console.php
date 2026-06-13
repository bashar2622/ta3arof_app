<?php

use Illuminate\Support\Facades\Schedule;
use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

// هذا الأمر يقوم بتنظيف الكاش القديم من قاعدة البيانات يومياً
Schedule::command('cache:prune')->daily();
