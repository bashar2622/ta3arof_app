<?php

namespace App\Http\Controllers;

use App\Models\PointPlan;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class PointPlanController extends Controller
{
    use ApiResponseTrait;

    public function exchangePoints(Request $request, $plan_id)
    {
        $user = Auth::user();
        $plan = PointPlan::findOrFail($plan_id);

        if ($user->wallet->coins < $plan->coins_cost) {
            return $this->errorResponse('العملات غير كافية ❌');
        }

        // حساب كمية النقاط مع البونص
        $totalPoints = $plan->points_amount;

        // التحقق من البونص وصلاحية الوقت
        if ($plan->bonus_points > 0 && $plan->bonus_ends_at && now()->lessThan($plan->bonus_ends_at)) {
            $totalPoints += $plan->bonus_points;
        }

        DB::transaction(function () use ($user, $plan, $totalPoints) {
            $user->wallet->decrement('coins', $plan->coins_cost);
            $user->wallet->increment('points', $totalPoints);

            // نصيحة: سجل العملية في جدول history لتعرف أن المستخدم حصل على بونص
        });

        return response()->json([
            'success' => true,
            'message' => 'تم الاستبدال بنجاح 🎉',
            'data' => [
                'new_points_balance' => $user->wallet->fresh()->points,
            ],
        ]);
    }
}
