<?php

namespace App\Http\Controllers;

use App\Events\MessageSent;
use App\Http\Resources\MyChatsResource;
use App\Models\Connection;
use App\Models\Message;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ChatController extends Controller
{
    use ApiResponseTrait;

    public function getChatMessages($receiverId)
    {
        $authId = Auth::id();

        // 1. البحث عن الـ Connection بين المستخدم الحالي والمستقبل
        $connection = Connection::where(function ($query) use ($authId, $receiverId) {
            $query->where('sender_id', $authId)->where('receiver_id', $receiverId);
        })->orWhere(function ($query) use ($authId, $receiverId) {
            $query->where('sender_id', $receiverId)->where('receiver_id', $authId);
        })->first();

        // 2. التحقق من المنطق (هل يوجد تعارف مقبول؟)
        if (! $connection || $connection->status !== 'accepted') {
            return response()->json([
                'status' => 500,
                'message' => 'يجب أن يكون هناك طلب تعارف مقبول لبدء المحادثة.',
                'can_chat' => false,
            ], 500); // نرسل 200 لأننا سنتعامل مع الحالة في الـ Bloc
        }

        // 3. جلب الرسائل في حال كان الاتصال مقبولاً
        $messages = Message::where('connection_id', $connection->id)
            ->orderBy('created_at', 'desc')
            ->paginate(20);

        return response()->json([
            'status' => 'success',
            'can_chat' => true,
            'connection_id' => $connection->id,
            'data' => $messages,
        ]);
    }

    // 1. جلب الرسائل السابقة (مع الترقيم Pagination)
    public function fetchMessages($connectionId)
    {
        $connection = Connection::where('id', $connectionId)
            ->where(function ($q) {
                $q->where('sender_id', Auth::id())->orWhere('receiver_id', Auth::id());
            })->firstOrFail();

        $messages = Message::where('connection_id', $connectionId)
            ->orderBy('created_at', 'desc')
            ->paginate(20);

        return response()->json($messages);
    }

    public function getMyChats()
    {
        $myChats = Connection::where(function ($q) {
            $q->where('sender_id', Auth::id())
                ->orWhere('receiver_id', Auth::id());
        })
            ->where('status', 'accepted') // فقط من وافقوا على التعارف
            ->with(['sender.profile', 'receiver.profile', 'lastMessage']) // جلب البيانات المهمة دفعة واحدة
            ->orderBy('last_activity_at', 'desc') // الأحدث أولاً
            ->get();

        return $this->successResponse(MyChatsResource::collection($myChats)); // ;
    }

    public function sendMessage(Request $request)
    {
        $request->validate([
            'receiver_id' => 'required|exists:users,id',
            'message' => 'required|string',
        ]);

        $authId = Auth::id();
        $receiverId = $request->receiver_id;

        // التحقق من وجود Connection مفعل قبل السماح بالإرسال
        $connection = Connection::where(function ($query) use ($authId, $receiverId) {
            $query->where('sender_id', $authId)->where('receiver_id', $receiverId);
        })->orWhere(function ($query) use ($authId, $receiverId) {
            $query->where('sender_id', $receiverId)->where('receiver_id', $authId);
        })->where('status', 'accepted')->first();

        if (! $connection) {
            return response()->json(['error' => 'لا يمكنك إرسال رسالة لهذا المستخدم حالياً'], 403);
        }

        // إنشاء الرسالة
        $message = Message::create([
            'connection_id' => $connection->id,
            'sender_id' => $authId,
            'message' => $request->message,
        ]);

        broadcast(new MessageSent($message))->toOthers();
        // تحديث آخر نشاط في الـ Connection (مهم لترتيب قائمة الشات)
        $connection->update([
            'last_message_id' => $message->id,
            'last_activity_at' => now(),
        ]);

        // ... الكود السابق الخاص بإنشاء الرسالة وتحديث الـ Connection كما هو

        return response()->json([

            'id' => $message->id,
            'connection_id' => $message->connection_id,
            'sender_id' => $message->sender_id,
            'message' => $message->message,
            'type' => 'text', // قيمة افتراضية بما أنك حالياً ترسل نصوص فقط
            'file_path' => null,
            'created_at' => $message->created_at,
            'updated_at' => $message->updated_at,

        ]);
    }

    public function isSpammer($messages, int $maxAllowed)
    {
        // مصفوفة لتجميع أوقات إرسال كل نص فريد
        // الشكل هيكون: ['مرحبا' => [1000, 3000, 5000]]
        $history = [];

        foreach ($messages as $msg) {
            $text = $msg['text'];
            $time = $msg['timestamp'];

            // إذا أول مرة نشوف النص ده، بنعمل له قائمة أوقات فاضية
            if (! isset($history[$text])) {
                $history[$text] = [];
            }

            // بنضيف وقت الرسالة الحالية لقائمة أوقات النص ده
            $history[$text][] = $time;

            // الحين بنشيك على القائمة الخاصة بالنص ده:
            // كم رسالة بنفس النص اتبعتت في آخر 10 ثوانٍ (10000 ملي ثانية)؟
            $countInWindow = 0;
            foreach ($history[$text] as $oldTime) {
                // إذا كان الفرق بين وقت الرسالة الحالية والرسالة القديمة أقل أو يساوي 10 ثوانٍ
                if (($time - $oldTime) <= 10000) {
                    $countInWindow++;
                }
            }

            // إذا تعدى عدد الرسائل المتزامنة الحد المسموح.. بوم! كفشنا السبامر
            if ($countInWindow > $maxAllowed) {
                return true;
            }
        }

        // إذا مر على كل الرسائل وما لقى أي مخالفة، المستخدم زي الفل
        return false;
    }
}
