<?php

namespace App\Http\Controllers;

use App\Jobs\VisitUser;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class VisitController extends Controller
{
    use ApiResponseTrait;

    public function visitUser(Request $request, $VisitedUserId)
    {
        VisitUser::dispatch($request->user()->id, $VisitedUserId);

        return response()->json([
            'status' => 'success',
            'message' => 'Visit processing in background',
        ]);
    }

    public function iVisited()
    {
        $user = Auth::user();

        $visits = $user->myVisits()
            ->with(['visitor.profile:user_id,name,avatar'])
            ->orderBy('last_visited_at', 'desc')
            ->get();

        $data = $visits->map(function ($visit) {
            $profile = $visit->visitor->profile;

            return [
                'id' => $visit->id,
                'user_id' => $visit->visited_id,
                'name' => $profile ? $profile->name : 'مستخدم',
                'image' => $profile->avatar,
                'time' => $visit->last_visited_at->diffForHumans(),
                'is_blurred' => false,
            ];
        });

        return $data;
    }

    /**
     * زوار بروفايلي (Profile Visitors)
     */
    public function whoVisitedMe()
    {
        $user = Auth::user();
        $isPremium = $user->is_premium; // التحقق من حالة الاشتراك

        $visits = $user->profileVisitors()
            ->with(['visitor.profile:user_id,name,avatar'])
            ->orderBy('last_visited_at', 'desc')
            ->get();

        $data = $visits->map(function ($visit) use ($isPremium) {
            $profile = $visit->visitor->profile;

            return [
                'id' => $visit->id,
                'user_id' => $isPremium ? $visit->visitor_id : null,
                'name' => ($isPremium && $profile)
                            ? $profile->name
                            : 'زائر لبروفايلك',
                'image' => $profile->avatar,
                'is_blurred' => ! $isPremium,
                'time' => $visit->last_visited_at->diffForHumans(),
            ];
        });

        return response()->json([
            'success' => true,
            'is_premium' => $isPremium,
            'data' => $data,
        ]);
    }
}
