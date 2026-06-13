<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\Auth;

class MapExpiredTrials extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:map-expired-trials';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Command description';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        Auth::user()->where('plan', 'trial')
            ->where('trial_ends_at', '<=', now())
            ->update(['plan' => 'free']);

        $this->info('Expired trials updated to free plan successfully.');
    }
}
