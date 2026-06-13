<?php

namespace App\Services;

use App\Repositories\UserInterestRepository;
use App\Models\User;
use Illuminate\Support\Facades\Auth;

class UserInterestService
{
    protected $userInterestRepository;

    public function __construct(UserInterestRepository $userInterestRepository)
    {
        $this->userInterestRepository = $userInterestRepository;
    }

    public function storeUserInterests(User $user, array $interestIds)
    {
        // استخدام repository لتخزين الاهتمامات
        $this->userInterestRepository->storeUserInterests($user, $interestIds);
        
    }
    public function getUserInterests()
    {
        $user = Auth::user();

        return $this->getUserInterests($user);
    }
}
