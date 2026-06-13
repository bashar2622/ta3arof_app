<?php

namespace App\Repositories;

use App\Models\User;
use App\Models\Interest;

class UserInterestRepository
{
    public function storeUserInterests(User $user, array $interestIds)
    {
        // تحديث الاهتمامات للمستخدم
        $user->interests()->sync($interestIds);
        if ($user->profile) {
            $user->profile->update([
                'profile_step' => max($user->profile->profile_step, 3),
            ]);
        }
    }

    public function getUserInterests($user)
    {
        return $user->interests();
    }
}
