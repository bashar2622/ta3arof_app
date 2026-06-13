<?php

namespace App\Services;

use App\Http\Resources\UserResource;
use App\Mail\OtpMail;
use App\Models\User;
use App\Repositories\RefreshTokenRepository;
use App\Repositories\UserRepository;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;
use Tymon\JWTAuth\Facades\JWTAuth;

class UserService
{
    protected $userRepo;

    protected $refreshTokenRepo;

    private int $accessExpire;

    private int $refreshExpire;

    public function __construct(UserRepository $userRepo, RefreshTokenRepository $refreshTokenRepo)
    {
        $this->userRepo = $userRepo;
        $this->refreshTokenRepo = $refreshTokenRepo;
        $this->accessExpire = (int) env('JWT_ACCESS_EXPIRE');
        $this->refreshExpire = (int) env('JWT_REFRESH_EXPIRE');
    }

    public function register($data)
    {
        $user = $this->userRepo->createUser($data);

        $accessToken = JWTAuth::fromUser($user);

        // Generate refresh token ONCE
        $refreshToken = bin2hex(random_bytes(64));

        $hashed = hash('sha256', $refreshToken);

        $this->refreshTokenRepo->storeOrUpdateToken(
            $user->id,
            $hashed,
            $this->refreshExpire
        );
        $userTrail = $this->userRepo->updatePlain($user);

        $userr = User::with('profile');

        return $this->buildTokenResponse($user, $accessToken, $refreshToken);
    }

    public function login(array $data)
    {
        $user = $this->userRepo->getUserByEmail($data['email']);

        // 1️⃣ المستخدم غير موجود
        if (! $user) {
            return [
                'type' => 'error',
                'reason' => 'user_not_found',
            ];
        }

        // 2️⃣ الحساب محظور نهائيًا
        if ($user->isBlocked()) {
            return [
                'type' => 'error',
                'reason' => 'blocked',
            ];
        }

        // 3️⃣ الحساب محظور مؤقتًا
        if ($user->isPinned()) {
            return [
                'type' => 'error',
                'reason' => 'pinned',
                'remaining_seconds' => $user->pinnedRemainingSeconds(),
                'remaining_human' => $user->pinnedRemainingHuman(),
            ];
        }

        // 4️⃣ كلمة المرور خاطئة
        if (! $this->userRepo->attempt($data)) {
            $user->increment('failed_login_attempts');
            $this->userRepo->checkPinUser($user);

            return [
                'type' => 'error',
                'reason' => 'invalid_password',
            ];
        }

        // 5️⃣ تسجيل دخول ناجح
        if ($user->status === 'pinned') {
            $this->userRepo->activateUser($user);
        }
        $accessToken = JWTAuth::fromUser($user);
        $refreshToken = bin2hex(random_bytes(64));

        $this->refreshTokenRepo->storeOrUpdateToken(
            $user->id,
            hash('sha256', $refreshToken),
            $this->refreshExpire
        );

        $this->userRepo->resetLoginAttempts($user);

        return [
            'type' => 'success',
            'data' => $this->buildTokenResponse($user, $accessToken, $refreshToken),
        ];
    }

    public function refreshToken(string $token)
    {
        $hashed = hash('sha256', $token);

        $record = $this->refreshTokenRepo->findByToken($hashed);

        if (! $record) {
            return null;
        }

        // ⛔ انتهى
        if ($record->expires_at < now()) {
            $this->refreshTokenRepo->deleteByToken($hashed);

            return null;
        }

        $user = $record->user;

        // 🔴 حظر دائم
        if ($user->status === 'blocked') {
            return [
                'status' => 'blocked',
            ];
        }

        // 🟠 حظر مؤقت
        if ($user->isPinned()) {
            return [
                'status' => 'pinned',
                'remaining_seconds' => $user->pinnedRemainingSeconds(),
                'remaining_human' => $user->pinnedRemainingHuman(),
            ];
        }

        // 🔁 ROTATION
        $this->refreshTokenRepo->deleteByToken($hashed);

        $newRefreshToken = bin2hex(random_bytes(64));

        $accessToken = JWTAuth::fromUser($user);

        $this->refreshTokenRepo->storeOrUpdateToken(
            $user->id,
            hash('sha256', $newRefreshToken),
            $this->refreshExpire
        );

        return $this->buildTokenResponse(
            $user,
            $accessToken,
            $newRefreshToken
        );
    }

    public function logout($refreshToken)
    {
        try {
            JWTAuth::parseToken()->invalidate();
        } catch (\Exception $e) {
        }

        if ($refreshToken) {
            $hashed = hash('sha256', $refreshToken);
            $this->refreshTokenRepo->deleteByToken($hashed);
        }
    }

    public function getAllUsers(Request $request)
    {
        $perPage = (int) $request->query('per_page', 5);

        return $this->userRepo
            ->getUsersQuery($request)
            ->paginate($perPage);
    }

    public function sendOtp($email)
    {
        try {
            $otp = rand(100000, 999999);

            $this->userRepo->passwordReset($email, $otp);
            Mail::to($email)->send(new OtpMail($otp));
        } catch (\Exception $e) {
            Log::error("فشل إرسال OTP إلى $email: ".$e->getMessage());
            throw new \Exception('فشل إرسال البريد الإلكتروني، يرجى المحاولة لاحقاً');
        }
    }

    public function verifyOtp($email, $otp)
    {
        $record = $this->userRepo->checkOtp($email);

        // 1. التحقق من وجود السجل وصحة الرمز
        if (! $record || $record->token !== $otp) {
            throw new \Exception('رمز التحقق غير صحيح');
        }

        // 2. التحقق من انتهاء الصلاحية
        if (Carbon::parse($record->created_at)->addMinutes(15)->isPast()) {
            // نحدث القاعدة لحذف الرمز المنتهي (اختياري)
            $this->userRepo->deleteOtp($email);
            throw new \Exception('انتهت صلاحية الرمز، يرجى طلب رمز جديد');
        }

        // إذا وصل الكود هنا، كل شيء سليم
        return true;
    }
    // UserService.php

    public function resetPassword($email, $otp, $newPassword)
    {
        // 1. نتحقق من الـ OTP مرة أخرى قبل التنفيذ النهائي
        $record = $this->userRepo->checkOtp($email);

        if (! $record || $record->token !== $otp) {
            throw new \Exception('فشل التحقق: رمز OTP غير صحيح أو منتهي');
        }

        // 2. إذا كان الكود صحيحاً، نقوم بالتحديث
        return $this->userRepo->updatePassword($email, $newPassword);
    }

    private function buildTokenResponse($user, $access, $refresh, $refreshExpire = null)
    {
        return [
            'user' => new UserResource($user),
            'token' => [
                'token_type' => 'Bearer',
                'access_token' => $access,
                'access_token_expires_at' => now()->addMinutes($this->accessExpire),
                'refresh_token' => $refresh,
                'refresh_token_expires_at' => $refreshExpire ?? now()->addMinutes($this->refreshExpire),
            ],
        ];
    }
}
