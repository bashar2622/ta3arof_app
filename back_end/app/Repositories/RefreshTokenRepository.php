<?php

namespace App\Repositories;

use App\Models\RefreshToken;

class RefreshTokenRepository
{
    public function storeOrUpdateToken($userId, $hashedToken, $expire)
    {
        return RefreshToken::updateOrCreate(
            ['user_id' => $userId],
            [
                'refresh_token' => $hashedToken,
                'expires_at' => now('UTC')->addMinutes((int)$expire),
            ]
        );
    }

    public function findByToken($token)
    {
        return RefreshToken::where('refresh_token', $token)->first();
    }

    public function deleteByToken($hashedToken)
    {
        RefreshToken::where('refresh_token', $hashedToken)->delete();
    }
    
}
