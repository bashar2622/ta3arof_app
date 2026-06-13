<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Services\FirebaseService;

class UserController extends Controller
{
    public function upgradeToPremium($id, FirebaseService $firebase)
    {
        $user = User::findOrFail($id);

        // 1. تحديث قاعدة البيانات
        $user->update(['plan' => 'premium']);

        // 2. إرسال إشعار صامت للموبايل ليحدث الـ Bloc فوراً
        if ($user->fcm_token) {
            $firebase->sendNotification(
                $user->fcm_token,
                null, // بلا عنوان ليكون صامتاً
                null, // بلا نص
                ['type' => 'plan_updated', 'plan' => 'premium']
            );
        }

        return response()->json(['message' => 'User upgraded successfully']);
    }
}
