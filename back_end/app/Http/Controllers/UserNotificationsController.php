<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Auth;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class UserNotificationsController extends Controller
{
    use ApiResponseTrait;

    public function getUserNotifications()
    {
        $user = Auth::user();

        // جلب الإشعارات مع البيانات المخزنة في حقل data
        // لارافيل يرتبها تلقائياً من الأحدث للأقدم
        $notifications = $user->notifications()->paginate(10);

        // سنقوم بتنسيق البيانات لترجع بشكل مفهوم لتطبيق الفلاتر
        $notifications->getCollection()->transform(function ($notification) {
            return [
                'id' => $notification->id,
                'type' => $notification->data['type'] ?? 'general',
                'actor_id' => $notification->data['actor_id'] ?? null,
                'message' => $notification->data['message'] ?? '',
                'actor_avatar' => $notification->data['actor_avatar'] ?? '',
                'is_read' => $notification->read_at !== null,
                'created_at' => $notification->created_at->toIso8601String(), // نرسل التاريخ الخام هنا
                'time_ago' => $notification->created_at->diffForHumans(), // اختياري للعر
            ];
        });

        return $this->successResponse($notifications);
    }

    public function markAsRead($id)
    {
        $notification = Auth::user()->notifications()->where('id', $id)->first();

        if ($notification) {
            $notification->markAsRead();
            return $this->successResponse(null, 'تم تحديد الإشعار كمقروء');
        }

        return $this->errorResponse('الإشعار غير موجود', 404);
    }
    public function getUnreadCount()
    {
        $count = Auth::user()->unreadNotifications()->count();

        return $this->successResponse(['unread_count' => $count]);
    }
    public function markAllAsRead()
    {
        Auth::user()->unreadNotifications->markAsRead();
        return $this->successResponse(null, 'تم تحديد الكل كمقروء');
    }

    public function deleteNotification($id)
    {
        $notification = Auth::user()->notifications()->where('id', $id)->first();

        if ($notification) {
            $notification->delete();
            return $this->successResponse(null, 'تم حذف الإشعار بنجاح');
        }

        return $this->errorResponse('الإشعار غير موجود', 404);
    }
}
