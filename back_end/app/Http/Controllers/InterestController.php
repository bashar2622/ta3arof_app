<?php

namespace App\Http\Controllers;

use App\Services\InterestService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class InterestController extends Controller
{
    use ApiResponseTrait;

    protected InterestService $interestService;

    public function __construct(InterestService $interestService)
    {
        $this->interestService = $interestService;
    }

    public function index()
    {
        $interests = $this->interestService->getInterests();
        return $this->successResponse($interests, 'تم جلب الاهتمامات بنجاح');
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|unique:interests,name',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse($validator->errors()->first(), 422);
        }

        $interest = $this->interestService->createInterest($request->only('name'));
        return $this->successResponse($interest, 'تم إنشاء الاهتمام بنجاح', 201);
    }

    public function show(int $id)
    {
        $interest = $this->interestService->getInterest($id);
        if (!$interest) {
            return $this->errorResponse('الاهتمام غير موجود', 404);
        }

        return $this->successResponse($interest, 'تم جلب الاهتمام بنجاح');
    }

    public function update(Request $request, int $id)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|unique:interests,name,' . $id,
        ]);

        if ($validator->fails()) {
            return $this->errorResponse($validator->errors()->first(), 422);
        }

        $interest = $this->interestService->updateInterest($id, $request->only('name'));
        if (!$interest) {
            return $this->errorResponse('الاهتمام غير موجود', 404);
        }

        return $this->successResponse($interest, 'تم تحديث الاهتمام بنجاح');
    }

    public function destroy(int $id)
    {
        $deleted = $this->interestService->deleteInterest($id);
        if (!$deleted) {
            return $this->errorResponse('الاهتمام غير موجود', 404);
        }

        return $this->successResponse(null, 'تم حذف الاهتمام بنجاح');
    }
}
