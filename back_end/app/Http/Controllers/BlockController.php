<?php

namespace App\Http\Controllers;

use App\Models\Block;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Traits\ApiResponseTrait;

class BlockController extends Controller
{
    use ApiResponseTrait;

    public function blockUser($blockedId)
    {
        $blockerId = Auth::id();

        // منع حظر النفس
        if ($blockerId == $blockedId) {
            return response()->json(['message' => 'لا يمكنك حظر نفسك'], 400);
        }

        // استخدام updateOrCreate لمنع تكرار السجلات
        Block::updateOrCreate([
            'blocker_id' => $blockerId,
            'blocked_id' => $blockedId,
        ]);

        return response()->json(['message' => 'تم حظر المستخدم بنجاح']);
    }
    public function getBlockedUsers()
    {
        $authId = Auth::id();

        // جلب سجلات الحظر مع بيانات المستخدم والبروفايل الخاص به
        $blocks = \App\Models\Block::where('blocker_id', $authId)
            ->with(['blockedUser.profile' => function ($q) {
                $q->select('user_id', 'name', 'avatar'); // نختار البيانات المهمة فقط
            }])
            ->get();

        // استخراج بيانات المستخدمين فقط من سجلات الحظر
        $users = $blocks->map(function ($block) {
            return $block->blockedUser;
        });

        return $this->successResponse($users);
    }
    public function unblockUser($blockedId)
    {
        $blockerId = Auth::id();

        // منع حظر النفس
        if ($blockerId == $blockedId) {
            return response()->json(['message' => 'لا يمكنك فك حظر نفسك'], 400);
        }

        // استخدام updateOrCreate لمنع تكرار السجلات
        Block::where('blocked_id', $blockedId)->where('blocker_id', $blockerId)->delete();

        return response()->json(['message' => 'تم الغاء حظر المستخدم ']);
    }
}
