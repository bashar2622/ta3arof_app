<?php

namespace App\Http\Controllers;

use App\Services\StreakService;
use Illuminate\Support\Facades\Auth;

class UserStreakController extends Controller
{
    protected $streakService;

    public function __construct(StreakService $streakService)
    {
        $this->streakService = $streakService;
    }

    public function checkIn()
    {
        $result = $this->streakService->checkIn(Auth::user());

        if (! $result) {
            return response()->json(['success' => false, 'message' => 'لا توجد حملة حالياً'], 404);
        }
        $streak = $result['streak'];
        $campaign = $result['campaign'];

        return response()->json([
            'success' => true,
            'data' => [
                'current_day' => $streak->current_day,
                'total_days' => $campaign->days_required,
                'last_check_in' => $streak->last_check_in,
                'is_completed' => (bool) $streak->completed,
                'can_check_in' => false, // دائماً false بعد الـ check-in مباشرة
                'daily_message' => $this->getRandomInspirationalMessage($streak->current_day),
                // توحيد الحقل ليكون دائماً قائمة جوائز كما يتوقع Flutter
                'rewards' => $campaign->rewards()->get(),
            ],
        ]);
    }

    public function getStreak()
    {
        // استدعاء الخدمة مباشرة لضمان الحصول على البيانات الكاملة
        $data = $this->streakService->getStreak(Auth::user());

        if (! $data) {
            return response()->json([
                'success' => true,
                'message' => 'No active campaign',
                'data' => null,
            ]);
        }
        $data['daily_message'] = $this->getRandomInspirationalMessage($data['current_day']);

        return response()->json([
            'success' => true,
            'message' => 'Success',
            'data' => $data, // سيعيد rewards, can_check_in, وكل ما أضفناه في الـ Service
        ]);
    }

    private function getRandomInspirationalMessage($day)
    {
        $messages = [
            1 => 'بداية رائعة! استمر',
            3 => 'ثلاثة أيام من الإبداع! أنت بطل',
            7 => 'أسبوع كامل! مذهل يا وحش',
        ];

        return $messages[$day] ?? 'فخورون باستمرارك!';
    }
}
