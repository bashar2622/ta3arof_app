<?php

namespace App\Http\Controllers;

use App\Jobs\LikeUser;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LikeController extends Controller
{
    use ApiResponseTrait;

    public function likeUser(Request $request, $likedUserId)
    {
        LikeUser::dispatch($request->user()->id, $likedUserId);

        return response()->json([
            'status' => 'success',
            'message' => 'Like processing in background',
        ]);
    }

    public function whoILiked()
    {
        $user = Auth::user();

        // نستخدم followingLikes لأنها تعود بـ Collection من موديل Like
        // ونستخدم receiver لأنها العلاقة المعرفة داخل موديل Like
        $likes = $user->followingLikes()
            ->with(['receiver.profile:user_id,name,avatar'])
            ->latest()
            ->get();

        $data = $likes->map(function ($like) {
            // الوصول للبروفايل يتم عبر الـ receiver الذي قمت بتعريفه في موديل Like
            $profile = $like->receiver->profile;

            return [
                'id' => $like->id,
                'user_id' => $like->liked_user_id, // الشخص الذي استلم الإعجاب
                'name' => $profile ? $profile->name : 'مستخدم غير معروف',
                'avatar' => $profile ? $profile->avatar : null,
                'liked_at' => $like->created_at->diffForHumans() ?? now()->diffForHumans(),
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $data,
        ]);
    }

    public function whoLikedMe()
    {
        $user = Auth::user();
        $isPremium = $user->is_premium;

        // نستخدم followerLikes لجلب من أعجبوا بي
        // ونستخدم sender للوصول لبيانات الشخص الذي ضغط الزر
        $likes = $user->followerLikes()
            ->with(['sender.profile:user_id,name,avatar'])
            ->latest()
            ->get();

        $data = $likes->map(function ($like) use ($isPremium) {
            $profile = $like->sender->profile;

            return [
                'id' => $like->id,
                'user_id' => $isPremium ? $like->user_id : null,
                'name' => ($isPremium && $profile)
                            ? $profile->name
                            : 'مستخدم معجب بك',
                'avatar' => ($isPremium && $profile) ? $profile->avatar : 'blurred_placeholder.png',
                'is_blurred' => ! $isPremium,
                'liked_at' => $like->created_at->diffForHumans(),
            ];
        });

        return response()->json([
            'success' => true,
            'is_premium' => $isPremium,
            'data' => $data,
        ]);
    }
}
