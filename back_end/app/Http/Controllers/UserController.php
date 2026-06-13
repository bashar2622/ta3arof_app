<?php

namespace App\Http\Controllers;

use App\Http\Resources\GetAllUsersResource;
use App\Services\ProfileService;
use App\Services\UserService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class UserController extends Controller
{
    use ApiResponseTrait;

    protected $userService;

    protected $profileService;

    public function __construct(UserService $userService, ProfileService $profileService)
    {
        $this->userService = $userService;
        $this->profileService = $profileService;
    }

    // public function getAllUsers(Request $request)
    // {
    //     $users = $this->userService->getAllUsers($request);

    //     $responseData = $users->toArray();
    //     $responseData['server_time'] = now()->timestamp;

    //     return $this->successResponse($responseData);
    // }
    public function getAllUsers(Request $request)
    {
        // 1. جلب البيانات من الـ Service (التي تعيد paginate)
        $users = $this->userService->getAllUsers($request);

        // 2. استخدام الـ Resource لتحويل الـ Users فقط
        $transformedUsers = GetAllUsersResource::collection($users->items());

        // 3. بناء الاستجابة بنفس أسماء الحقول في الـ HomeModel بدارت
        return response()->json([
            'data' => $transformedUsers, // قائمة المستخدمين
            'current_page' => $users->currentPage(),
            'last_page' => $users->lastPage(),
            'per_page' => $users->perPage(),
            'total' => $users->total(),
            'next_page_url' => $users->nextPageUrl(),
            'prev_page_url' => $users->previousPageUrl(),
            'path' => $users->path(),
            'server_time' => now()->timestamp, // تأكد أنه رقم (Integer)
        ]);
    }

    public function register(Request $request)
    {
        $validate = Validator::make($request->all(), [
            'email' => 'required|email|unique:users',
            'password' => 'required|string|min:6',
        ]);

        if ($validate->fails()) {
            return $this->errorResponse($validate->errors(), 422);
        }
        $result = $this->userService->register($request->only(['email', 'password']));

        return $this->successResponse($result);
    }

    public function login(Request $request)
    {
        $validate = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required|string',
        ]);

        if ($validate->fails()) {
            return $this->errorResponse($validate->errors(), 422);
        }

        $result = $this->userService->login($request->only('email', 'password'));

        if ($result['type'] === 'error') {
            return match ($result['reason']) {
                'user_not_found' => $this->errorResponse(
                    __('passwords.user'),
                    404
                ),

                'invalid_password' => $this->errorResponse(
                    __('auth.password'),
                    401
                ),

                'blocked' => $this->errorResponse(
                    __('auth.blocked'),
                    403
                ),

                'pinned' => $this->errorResponse([
                    'message' => 'حسابك محظور مؤقتًا',
                    'remaining_seconds' => $result['remaining_seconds'],
                    'remaining_human' => $result['remaining_human'],
                ], 423),
            };
        }

        return $this->successResponse($result['data']);
    }

    public function refresh(Request $request)
    {
        $v = Validator::make($request->all(), [
            'refresh_token' => 'required|string',
        ]);

        if ($v->fails()) {
            return $this->errorResponse($v->errors(), 422);
        }

        $result = $this->userService->refreshToken($request->refresh_token);

        if (! $result) {
            return $this->errorResponse('Invalid or expired refresh token', 401);
        }

        return $this->successResponse($result);
    }

    public function logout(Request $request)
    {
        $refresh = $request->input('refresh_token');

        $this->userService->logout($refresh);

        return $this->successResponse([], 'Logged out successfuly', 201);
    }

    public function updateFcmToken(Request $request)
    {
        // 1. التحقق من البيانات
        $request->validate([
            'fcm_token' => 'required|string',
        ]);

        // 2. تحديث التوكن للمستخدم الحالي
        $user = $request->user();
        $user->fcm_token = $request->fcm_token;
        $user->save();

        return $this->successResponse([], 'FCM Token saved successfully', 200);
    }

    public function sendOtp(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
        ]);

        try {
            $this->userService->sendOtp($request->email);

            return $this->successResponse(
                ['email' => $request->email],
                'تم ارسال رمز التحقق، تحقق من بريدك الالكتروني'
            );
        } catch (\Exception $e) {
            // إرجاع رسالة الخطأ التي قمنا بتعريفها في الـ Service
            return $this->errorResponse($e->getMessage(), 500);
        }
    }

    public function verifyOtp(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'otp' => 'required',
        ]);

        try {
            // استدعاء الـ Service
            $this->userService->verifyOtp($request->email, $request->otp);

            // إذا لم يحدث Exception، نرسل نجاح
            return $this->successResponse(
                ['email' => $request->email],
                'تم التحقق من الرمز بنجاح'
            );
        } catch (\Exception $e) {
            // هنا نمسك رسالة الخطأ القادمة من الـ Service ونرسلها للمستخدم
            return $this->errorResponse($e->getMessage(), 400);
        }
    }
    // AuthController.php

    public function resetPassword(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:users,email',
            'otp' => 'required|numeric',
            'password' => 'required|confirmed|min:8',
        ]);
        try {
            $this->userService->resetPassword(
                $request->email,
                $request->otp,
                $request->password
            );

            return $this->successResponse(null, 'تم تغيير كلمة المرور بنجاح، يمكنك تسجيل الدخول الآن');
        } catch (\Exception $e) {
            return $this->errorResponse($e->getMessage(), 400);
        }
    }

    public function filterMessage(string $message, array $blacklist): string
    {
        // 1. تفكيك الجملة إلى كلمات بناءً على المسافات
        $words = explode(' ', $message);

        // مصفوفة فارغة لتجميع الكلمات بعد فحصها
        $cleanWords = [];

        // 2. لوپ واحد فقط يمر على كلمات الرسالة
        foreach ($words as $word) {

            // 3. الفحص الذكي: هل الكلمة الحالية موجودة داخل قائمة الحظر؟
            if (in_array($word, $blacklist)) {
                // إذا محظورة، نضع نجوم بنفس عدد الأحرف أو نجوم ثابتة
                $cleanWords[] = '***';
            } else {
                // إذا سليمة، نضيف الكلمة كما هي
                $cleanWords[] = $word;
            }
        }

        // 4. إعادة تجميع الكلمات لتصبح جملة واحدة تفصل بينها مسافات
        return implode(' ', $cleanWords);
    }

    public function getUnreadCount(array $messages, int $currentUserId): int
    {
        $messagesUnRead = 0;

        foreach ($messages as $message) {
            // الشرط المباشر: إذا كان المرسل ليس أنا، والرسالة غير مقروءة
            if ($message['sender_id'] != $currentUserId && $message['is_read'] == false) {
                $messagesUnRead++;
            }
        }

        // مهم جداً: إرجاع النتيجة النهائية لكي يستفيد منها الكنترولر أو الواجهة
        return $messagesUnRead;
    }
}
