<?php

namespace App\Http\Controllers;

use App\Models\CoinPlan;
use App\Models\CoinTransaction;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class CoinTransactionController extends Controller
{
    use ApiResponseTrait;

    public function purchase(Request $request)
    {
        $request->validate([
            'plan_id' => 'required|exists:coin_plans,id',
            'method' => 'required',
            'receipt_image' => 'required_if:method,manual|image',
        ]);

        $plan = CoinPlan::find($request->plan_id);

        // التحقق من وجود بونص صالح وقت الطلب
        $offeredBonus = 0;
        if ($plan->bonus_coins > 0 && $plan->bonus_ends_at && now()->lessThan($plan->bonus_ends_at)) {
            $offeredBonus = $plan->bonus_coins;
        }

        // تسجيل العملية مع البونص الموعود
        $transaction = CoinTransaction::create([
            'user_id' => Auth::id(),
            'plan_id' => $plan->id,
            'amount_paid' => $plan->price,
            'bonus_offered' => $offeredBonus, // تخزين البونص لضمان حق المستخدم
            'payment_method' => $request->method,
            'rejection_reason' => '',
            'status' => 'pending',
        ]);

        if ($request->method == 'manual') {
            $path = $request->file('receipt_image')->store('private/receipts', 'local');
            $transaction->update(['receipt_path' => $path]);
        }

        return response()->json([
            'success' => true,
            'message' => 'تم تسجيل العملية، سيتم إضافة الرصيد (شاملاً البونص إن وجد) بعد المراجعة.',
        ]);
    }
}
