<?php

namespace App\Repositories;

use App\Http\Resources\ProfileResource;
use App\Http\Resources\UserDetailsResource;
use App\Models\Profile;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;

class ProfileRepository
{
    public function getAll()
    {
        $query = Profile::get();

        return $query;
    }

    public function create(array $data)
    {
        return Profile::create($data);
    }

    public function getById($id)
    {
        return Profile::find($id);
    }

    public function getByUser($userId)
    {
        return Profile::where('user_id', $userId)->first();

    }

    public function getByUserId($userId)
    {
        $data = Profile::where('user_id', $userId)->first();

        return new ProfileResource($data);

    }

    public function getUserProfileData()
    {
        $user = Auth::user();

        return new UserDetailsResource($user);
    }

    public function searchForUserProfile($idenifier)
    {
        $profile = Profile::where('identifier', $idenifier)->first();
        if (! $profile) {
            return;
        }
        $user = $profile->user;

        return new UserDetailsResource($user);
    }

    public function delete(Profile $profile)
    {
        $profile->delete();
    }

    public function deleteImage(Profile $profile)
    {
        if ($profile->avatar && Storage::disk('public')->exists($profile->avatar)) {
            Storage::disk('public')->delete($profile->avatar);
        }
    }

    public function update(Profile $profile, array $data)
    {
        $profile->fill($data);
        $profile->save();
        $profile->profile_step = $profile->calculateProfileStep();
        $profile->save();

        return $profile;
    }

    public function uploadProfileImage($image)
    {
        $extension = $image->getClientOriginalExtension();

        do {
            $filename = uniqid().'.'.$extension;
            $path = "profiles/{$filename}";
        } while (Storage::disk('public')->exists($path));

        Storage::disk('public')->put($path, file_get_contents($image));

        return $path;
    }
}
