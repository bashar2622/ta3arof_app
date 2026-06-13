<?php

namespace App\Providers;


use App\Http\Controllers\ProfileController;
use App\Http\Controllers\UserController;
use App\Repositories\InterestRepository;
use App\Repositories\ProfileRepository;
use App\Repositories\RefreshTokenRepository;
use App\Repositories\Userrepository;
use App\Services\InterestService;
use App\Services\ProfileService;
use App\Services\UserService;
use App\Services\UserInterestService;
use App\Repositories\UserInterestRepository;
use Illuminate\Broadcasting\Events\PresenceChannelMemberRemoved;
use App\Listeners\UpdateUserOfflineStatus;
use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Event;
use Illuminate\Support\Facades\Broadcast;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {

        $this->app->singleton(ProfileRepository::class);
        $this->app->singleton(UserRepository::class);
        $this->app->singleton(RefreshTokenRepository::class);
        $this->app->singleton(InterestRepository::class);
        $this->app->singleton(UserInterestRepository::class);

        // Services
        $this->app->singleton(ProfileService::class);
        $this->app->singleton(UserService::class);
        $this->app->singleton(InterestService::class);
        $this->app->singleton(UserInterestService::class);
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {

        \Illuminate\Support\Facades\Event::listen('Illuminate\Broadcasting\*', function ($eventName, $data) {
            \Illuminate\Support\Facades\Log::info("EVENT FIRED: " . $eventName);
        });
        Broadcast::routes(['middleware' => ['api', 'auth:api']]);
        require base_path('routes/channels.php');

        Event::listen(
            Illuminate\Broadcasting\Events\PresenceChannelMemberRemoved::class,
            UpdateUserOfflineStatus::class
        );
    }
}
