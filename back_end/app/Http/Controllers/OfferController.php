<?php

namespace App\Http\Controllers;

use App\Models\Offer;
use App\Services\OfferService;
use Exception;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Request;

class OfferController extends Controller
{
    public function getOffers()
    {
        $user = Auth::user();

        // 1. نجلب أول عرض متاح ولم يتجاوز المستخدم حد الاستخدام فيه
        $firstOffer = Offer::where('is_active', true)
            ->where('start_at', '<=', now())
            ->where('end_at', '>=', now())
            ->where(function ($query) use ($user) {

                $query->whereDoesntHave('users', function ($q) use ($user) {
                    $q->where('user_id', $user->id);
                })
                    ->orWhereHas('users', function ($q) use ($user) {
                        // التأكد أن عدد المطالبات الحالية أقل من الحد الأقصى المسموح به للعرض
                        $q->where('user_id', $user->id)
                            ->whereColumn('user_offers.claimed_count', '<', 'offers.max_claims');
                    });
            })
            ->inRandomOrder()
            ->first();

        // إذا لم توجد عروض مناسبة للمستخدم
        if (! $firstOffer) {
            return response()->json([
                'status' => true,
                'offers' => [],
                'server_time' => now()->toDateTimeString(),
            ]);
        }

        // 2. نجلب بقية العروض التي تنتهي في نفس اللحظة (لتوحيد العداد التنازلي في Flutter)
        // مع تطبيق نفس شروط فحص الـ claims
        $offers = Offer::where('is_active', true)
            ->where('end_at', $firstOffer->end_at)
            ->where('start_at', '<=', now())
            ->where(function ($query) use ($user) {
                $query->whereDoesntHave('users', function ($q) use ($user) {
                    $q->where('user_id', $user->id);
                })
                    ->orWhereHas('users', function ($q) use ($user) {
                        $q->where('user_id', $user->id)
                            ->whereColumn('user_offers.claimed_count', '<', 'offers.max_claims');
                    });
            })
            ->inRandomOrder()
            ->limit(3)
            ->get();

        return response()->json([
            'status' => true,
            'offers' => $offers,
            'server_time' => now()->toDateTimeString(),
        ]);
    }

    public function claimOffer(Request $request, int $offerId)
    {
        $user = Auth::user();

        try {
            $result = (new OfferService)->grantOfferReward($user, $offerId);

            return response()->json($result);
        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => $e->getMessage(),
            ], 400);
        }
    }
}
