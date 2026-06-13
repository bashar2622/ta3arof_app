<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\CoinTransaction;
use Illuminate\Support\Facades\Storage;

class DashboardController extends Controller
{
    public function viewReceipt(CoinTransaction $transaction)
    {
        // التأكد من وجود ملف
        if (! $transaction->receipt_path || ! Storage::disk('local')->exists($transaction->receipt_path)) {
            abort(404);
        }

        // قراءة الملف وإرجاعه كـ Response صوري
        return Storage::disk('local')->response($transaction->receipt_path);
    }
}
