<?php

use App\Http\Controllers\Admin\DashboardController;
use App\Http\Controllers\BlockController;
use App\Http\Controllers\ChatController;
use App\Http\Controllers\CoinPlanController;
use App\Http\Controllers\CoinTransactionController;
use App\Http\Controllers\ConnectionController;
use App\Http\Controllers\InterestController;
use App\Http\Controllers\LikeController;
use App\Http\Controllers\OfferController;
use App\Http\Controllers\PointPlanController;
use App\Http\Controllers\PrizeController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\UserInterestController;
use App\Http\Controllers\UserNotificationsController;
use App\Http\Controllers\UserStreakController;
use App\Http\Controllers\VisitController;
use App\Http\Controllers\WalletController;
use App\Http\Middleware\IsAdmin;
use App\Http\Middleware\LoginAttempts;
use App\Http\Middleware\UserStatus;
use App\Mail\OtpMail;
use Illuminate\Support\Facades\Route;

// ⚠️ عند عدم وجود مسار مطابق
Route::fallback(fn () => response()->json([
    'message' => 'الصفحة غير موجودة',
    'status' => 404,
], 404));

Route::controller(UserController::class)->group(function () {

    Route::middleware('auth:api')->prefix('streak')->group(function () {
        // 🔥 يعمل check-in + يعطي reward
        Route::post('/check-in', [UserStreakController::class, 'checkIn']);
        // 📊 فقط جلب البيانات بدون check-in
        Route::get('/', [UserStreakController::class, 'getStreak']);

    });

    Route::post('/register', 'register');
    Route::middleware([LoginAttempts::class])->post('/login', 'login');
    Route::post('/send-otp', [UserController::class, 'sendOtp']);
    Route::post('/verify-otp', [UserController::class, 'verifyOtp']);
    Route::post('/reset-password', [UserController::class, 'resetPassword']);
    Route::middleware('throttle:10,1')->post('/refresh', 'refresh');
    Route::middleware('auth:api')->post('/logout', 'logout');
    Route::middleware('auth:api')->get('/getAllUsers', 'getAllUsers');
});

Route::middleware(['auth:api', UserStatus::class])->group(function () {
    Route::apiResource('profile', ProfileController::class);
    Route::patch('profile', [ProfileController::class, 'update']);
    Route::get('searchForUserProfile', [ProfileController::class, 'searchForUserProfile']);
    Route::get('getUserProfile', [ProfileController::class, 'getUserProfile']);

    Route::post('/storeUserInterests', [UserInterestController::class, 'store']);
    Route::post('/storeUserInterests', [UserInterestController::class, 'store']);

    Route::get('/getUserInterests', [UserInterestController::class, 'getUserInterests']);
    Route::apiResource('interests', InterestController::class);
    Route::patch('update_status', [UserController::class, 'update_status']);

    Route::post('likeUser/{likedUserId}', [LikeController::class, 'likeUser']);
    Route::post('visitUser/{visitedUserId}', [LikeController::class, 'visitUser']);
    Route::post('update-fcm-token', [UserController::class, 'updateFcmToken']);

    Route::post('/ta3arof/send', [ConnectionController::class, 'sendRequest']);
    // 2. الرد على الطلب (قبول أو رفض)
    Route::post('/ta3arof/respond', [ConnectionController::class, 'respondToRequest']);
    // 3. جلب قائمة طلبات التعارف الواردة للمستخدم
    Route::get('/ta3arof/requests', [ConnectionController::class, 'getPendingRequests']);
    //
    Route::get('notification/user', [UserNotificationsController::class, 'getuserNotifications']);
    //
    Route::get('/getBlockedUsers', [BlockController::class, 'getBlockedUsers']);

    Route::post('/unblockUser/{id}', [BlockController::class, 'unblockUser']);

    //
    Route::post('/notification/markAllAsRead', [UserNotificationsController::class, 'markAllAsRead']);
    Route::get('/notification/getUnreadCount', [UserNotificationsController::class, 'getUnreadCount']);
    Route::post('/notification/markAsRead/{id}', [UserNotificationsController::class, 'markAsRead']);

    Route::post('/notification/delete/{id}', [UserNotificationsController::class, 'deleteNotication']);

    Route::get('connections/user', [ConnectionController::class, 'getUserRequest']);

    Route::post('user/block/{id}', [BlockController::class, 'blockUser']);

    Route::post('chat/send', [ChatController::class, 'sendMessage']);
    Route::get('getChatMessages/{id}', [ChatController::class, 'getChatMessages']);
    Route::get('chats/user', [ChatController::class, 'getMyChats']);
    Route::get('chat/user/{connection_id}', [ChatController::class, 'fetchMessages']);

    Route::apiResource('prize', PrizeController::class);
    Route::get('spin', [PrizeController::class, 'spin']);
    Route::patch('prize/exchange/{prize_id}', [PrizeController::class, 'exchange']);

    // طلب شحن جديد
    Route::post('/coins/purchase', [CoinTransactionController::class, 'purchase']);

    // جلب الخطط المتوفرة (ليختار منها المستخدم في Flutter)
    Route::get('/coins/plans', [CoinPlanController::class, 'index']);
    Route::get('getUserStore', [WalletController::class, 'getUserStore']);
    Route::patch('exchangePoints/{plan_id}', [PointPlanController::class, 'exchangePoints']);
    Route::get('getOffers', [OfferController::class, 'getOffers']);
    Route::get('claimOffer/{offer_id}', [OfferController::class, 'claimOffer']);
    Route::get('/likes/who-i-liked', [LikeController::class, 'whoILiked']);
    Route::get('/likes/who-liked-me', [LikeController::class, 'whoLikedMe']);

    Route::get('/visits/i-visited', [VisitController::class, 'iVisited']);
    Route::get('/visits/who-visited-me', [VisitController::class, 'whoVisitedMe']);
});

Route::middleware(['auth:api', IsAdmin::class])->prefix('admin')->group(function () {
    // لا يمكن الوصول لهذا الرابط إلا إذا كان المستخدم آدمن
    Route::get('/admin/receipts/{transaction}', [DashboardController::class, 'viewReceipt'])->name('admin.receipt.view');
    // لاحظ المسار سيكون: /api/admin/users
    Route::get('/users', [App\Http\Controllers\Admin\UserController::class, 'index']);
    Route::post('/users/{id}/upgrade', [App\Http\Controllers\Admin\UserController::class, 'upgradeToPremium']);
});

// للتجربة فقط في المتصفح
Route::get('/test-mail', function () {
    return new OtpMail('123456');
});
