<?php

namespace App\Http\Controllers;

use App\Services\ProfileService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class ProfileController extends Controller
{
    use ApiResponseTrait;

    protected $profileService;

    public function __construct(ProfileService $profileService)
    {
        $this->profileService = $profileService;
    }

    public function index(Request $request)
    {
        $profiles = $this->profileService->getProfiles($request);

        return $this->successResponse($profiles, 'تم جلب الملفات الشخصية  بنجاح');
    }

    public function show(int $id)
    {
        $officeData = $this->profileService->getProfile($id);
        if (! $officeData) {
            return $this->errorResponse('الملف غير موجود', 404);
        }

        return $this->successResponse($officeData, 'تم جلب بيانات الملف بنجاح');
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'nullable',
            'bio' => 'nullable|string',
            'birthdate' => 'nullable|date',
            'gender' => 'nullable|string',
            'avatar' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:4092',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse($validator->errors()->first(), 422);
        }
        $profile = $this->profileService->createProfile($request->all());

        return $this->successResponse($profile, 'تم إنشاء الملف بنجاح', 201);
    }

    public function update(Request $request)
    {

        $validator = Validator::make($request->all(), [
            'bio' => 'sometimes|string',
            'avatar' => 'sometimes|image|mimes:jpg,jpeg,png,gif|max:4092',
            'name' => 'sometimes|string',
            'birthdate' => 'sometimes|string',
            'delete_image' => 'sometimes|boolean',
            'profile_step' => 'sometimes|integer',
            'country' => 'sometimes',
            'lat' => 'sometimes',
            'long' => 'sometimes',
            'city' => 'sometimes',
            'country_code' => 'sometimes',

        ]);

        if ($validator->fails()) {
            return $this->errorResponse($validator->errors()->first(), 422);
        }

        $updated = $this->profileService->updateProfile($request->all());
        if (! $updated) {
            return $this->errorResponse('الملف غير موجود', 404);
        }

        return $this->successResponse($updated, 'تم تحديث بيانات الملف بنجاح');
    }

    public function destroy($id)
    {
        $deleted = $this->profileService->deleteProfile($id);
        if (! $deleted) {
            return $this->errorResponse('الملف غير موجود', 404);
        }

        return $this->successResponse(null, 'تم حذف الملف بنجاح');
    }

    public function getUserProfile()
    {
        $officeData = $this->profileService->getUserProfile();
        if (! $officeData) {
            return $this->errorResponse('لم يتم العثور على ملف شخصي لهذا المستخدم', 404);
        }

        return $this->successResponse($officeData, 'تم جلب بيانات الملف بنجاح');
    }

    public function searchForUserProfile(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'identifier' => 'sometimes',
        ]);
        if ($validator->fails()) {
            return $this->errorResponse($validator->errors()->first(), 422);
        }
        $officeData = $this->profileService->searchForUserProfile($request->identifier);
        if (! $officeData) {
            return $this->errorResponse('لم يتم العثور على المستخدم', 404);
        }

        return $this->successResponse($officeData, 'تم جلب بيانات الملف بنجاح');
    }

    public function try_queue()
    {
        return $this->successResponse([], '');
    }
}
