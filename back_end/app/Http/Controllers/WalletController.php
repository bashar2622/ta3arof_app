<?php

namespace App\Http\Controllers;

use App\Models\CoinPlan;
use App\Models\PointPlan;
use App\Models\Prize;
use App\Models\Wallet;
use App\Traits\ApiResponseTrait;
use Illuminate\Support\Facades\Auth;

class WalletController extends Controller
{
    use ApiResponseTrait;

    public function getUserStore()
    {
        $id = Auth::id();

        $wallet = Wallet::all()->where('user_id', $id)->first();
        $coinsPlans = CoinPlan::all();
        $pointPlans = PointPlan::all();
        $prizes = Prize::all()->where('is_buyable', '=', 1)->where('is_active', '=', '1')->values();
        $data = [
            'wallet' => $wallet,
            'coinsPlans' => $coinsPlans,
            'pointPlans' => $pointPlans,
            'prizes' => $prizes,
        ];

        return $this->successResponse($data);
    }
}
