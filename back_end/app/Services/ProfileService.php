<?php

namespace App\Services;

use App\Repositories\ProfileRepository;
use Illuminate\Support\Facades\Auth;

class ProfileService
{
    protected $profileRepo;

    public function __construct(ProfileRepository $profileRepo)
    {
        $this->profileRepo = $profileRepo;
    }

    public function getUserProfile()
    {

        $profile = $this->profileRepo->getUserProfileData();

        return $profile;
    }

    public function searchForUserProfile($idenifier)
    {

        $profile = $this->profileRepo->searchForUserProfile($idenifier);

        return $profile;
    }

    public function getProfiles()
    {
        return $this->profileRepo->getAll();
    }

    public function getProfile($id)
    {
        return $this->profileRepo->getByUserId($id);
    }

    public function createProfile(array $data)
    {
        if (isset($data['avatar']) && $data['avatar']->isValid()) {
            $image = $this->profileRepo->uploadProfileImage($data['avatar']);
            $data['avatar'] = $image;
        }
        $data['user_id'] = Auth::id();

        return $this->profileRepo->create($data);
    }

    public function updateProfile(array $data)
    {
        $id = Auth::id();

        $profile = $this->profileRepo->getByUser($id);
        if (! $profile) {
            return null;
        }

        if (isset($data['delete_image']) && $data['delete_image'] == true) {
            // Delete the image if it exists
            $this->profileRepo->deleteImage($profile);

            // Set the image field to null in the database
            $data['avatar'] = null;
        }

        // إذا تم رفع صورة جديدة
        if (isset($data['avatar']) && $data['avatar']->isValid()) {
            $this->profileRepo->deleteImage($profile);
            $image = $this->profileRepo->uploadProfileImage($data['avatar']);
            $data['avatar'] = $image;
        }

        return $this->profileRepo->update($profile, $data);
    }

    public function deleteProfile($id)
    {
        $office = $this->profileRepo->getById($id);
        if (! $office) {
            return false;
        }

        $this->profileRepo->deleteImage($office);
        $this->profileRepo->delete($office);

        return true;
    }
}
