<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Http\Resources\ConnectionResource;
use App\Jobs\Ta3arofRequest;
use App\Jobs\Ta3arofResponse;
use App\Models\Connection;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Traits\ApiResponseTrait;

class ConnectionController extends Controller
{
    use ApiResponseTrait;
    // داخل الـ Controller
    public function sendRequest(Request $request)
    {
        $request->validate(['receiver_id' => 'required|exists:users,id']);
        $sender = Auth::user();

        // منع المستخدم من إرسال طلب لنفسه (أمان)
        if ($sender->id == $request->receiver_id) {
            return response()->json(['message' => 'ما فيك تبعت سلام لحالك! 😉'], 400);
        }

        // التحقق إذا كان هناك طلب سابق فعلياً (بدل الـ try-catch)
        $exists = Connection::where('sender_id', $sender->id)
            ->where('receiver_id', $request->receiver_id)
            ->exists();
        if ($exists) {
            return response()->json(['message' => 'بعتت سلام من قبل، انتظر الرد! ⏳'], 400);
        }

        $receiver = User::with('profile')->findOrFail($request->receiver_id);

        // حساب الاهتمامات (يفضل نقل هذا لميثود داخل موديل User)
        // $commonInterestsCount = $sender->calculateCommonInterestsWith($receiver);
        $commonInterestsCount = $sender->interests()
            ->whereIn('interests.id', $receiver->interests->pluck('id'))

            ->count();
        if ($commonInterestsCount <= 1) {
            return response()->json([
                'message' => "ما فيك تتعرف ع {$receiver->profile->name}.. ما بشاركك نفس الاهتمامات 🩹🤫"
            ], 409);
        }

        $connection = Connection::create([
            'sender_id' => $sender->id,
            'receiver_id' => $receiver->id,
            'common_interests_count' => $commonInterestsCount,
            'status' => 'pending'
        ]);

        // إرسال الجوب (ممتاز!)
        Ta3arofRequest::dispatch($sender->id, $receiver->id, $receiver->fcm_token, $sender->profile->name);

        return response()->json(['message' => 'تم إرسال سلام التعارف بنجاح!', 'data' => $connection]);
    }

    // وظيفة الرد (قبول أو رفض)
    public function respondToRequest(Request $request)
    {
        $user = Auth::user();

        $request->validate([
            'sender_id' => 'required|exists:users,id',
            'action' => 'required|in:accepted,blocked'
        ]);


        $connection = Connection::where('receiver_id', $user->id)
            ->where('sender_id', $request->sender_id)
            ->firstOrFail();

        if (!$connection) {
            return response()->json(['message' => 'تم رفض الطلب.', 409]);
        }

        $connection->update(['status' => $request->action]);
        $fcm_token = User::where('id', $request->sender_id)->value('fcm_token');
        Ta3arofResponse::dispatch($request->sender_id,  Auth::id(), $fcm_token, $user->profile->name, $request->action);

        if ($request->action === 'accepted') {
            // هنا يفتح الشات! يمكنك إرسال حدث (Event) لـ Pusher لفتح نافذة الشات في Flutter فوراً
            return response()->json(['message' => 'تم قبول التعارف، يمكنكما الدردشة الآن!']);
        }

        return response()->json(['message' => 'تم رفض الطلب.', 409]);
    }

    public function getUserRequest()
    {
        $requests = Connection::with([
            'sender.profile:id,user_id,name,avatar'
        ])->where('receiver_id', Auth::id())
            ->paginate(10);

        return $this->successResponse(
            ConnectionResource::collection($requests)

        );
    }
}
