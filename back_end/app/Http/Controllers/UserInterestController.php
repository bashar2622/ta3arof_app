<?php

namespace App\Http\Controllers;

use App\Services\UserInterestService;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Traits\ApiResponseTrait;

class UserInterestController extends Controller
{
    use ApiResponseTrait;
    protected $userInterestService;

    public function __construct(UserInterestService $userInterestService)
    {
        $this->userInterestService = $userInterestService;
    }

    // لتخزين الاهتمامات للمرة الأولى
    public function store(Request $request)
    {
        $request->validate([
            'interest_ids' => 'required|array',
            'interest_ids.*' => 'exists:interests,id', // تأكد من وجود المعرفات في جدول الاهتمامات
        ]);

        $user = Auth::user(); // الحصول على المستخدم المسجل الدخول

        // تخزين الاهتمامات
        $this->userInterestService->storeUserInterests($user, $request->interest_ids);

        return response()->json(['message' => 'تم تخزين الاهتمامات بنجاح'], 200);
    }

    // لتحديث الاهتمامات
    public function update(Request $request)
    {
        $request->validate([
            'interest_ids' => 'required|array',
            'interest_ids.*' => 'exists:interests,id', // تأكد من وجود المعرفات في جدول الاهتمامات
        ]);

        $user = Auth::user(); // الحصول على المستخدم المسجل الدخول

        // تحديث الاهتمامات
        $this->userInterestService->storeUserInterests($user, $request->interest_ids);

        return response()->json(['message' => 'تم تحديث الاهتمامات بنجاح'], 200);
    }

    public function getUserInterests()
    {
        $interets = $this->getUserInterests();
        return $this->successResponse(['interets' => $interets], 200);
    }
}
