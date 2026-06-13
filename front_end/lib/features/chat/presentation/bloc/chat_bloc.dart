import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dart_pusher_channels/dart_pusher_channels.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/socket_service.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';
import 'package:ta3arof/features/chat/domain/use_case/get_my_chats_usecase.dart';
import 'package:ta3arof/features/chat/domain/use_case/send_message_usecase.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_event.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetMyMessagesUsecase getMyMessagesUsecase;
  final SendMessageUsecase sendMessageUsecase;
  final LaravelEchoService echoService;

  PrivateChannel? _currentChatChannel;
  ChatBloc({
    required this.getMyMessagesUsecase,
    required this.echoService,
    required this.sendMessageUsecase,
  }) : super(ChatState()) {
    final currentUserId = sl<SharedPreferenceStorage>().sharedPreferences
        .getInt('user_id');
    // دالة تهيئة السوكيت
    void initSocketListing(int connectionId) {
      _currentChatChannel?.unsubscribe();
      _currentChatChannel = echoService.subscribeToChat(
        connectionId,
        'message.sent',
        (data) {
          try {
            // 1. تحويل البيانات إلى Map إذا وصلت كـ String
            final Map<String, dynamic> messageData;
            if (data is String) {
              messageData = jsonDecode(data);
            } else {
              messageData = Map<String, dynamic>.from(data);
            }

            // 2. استخراج الرسالة (بناءً على ما رأيناه في Terminal السيرفر)
            // السيرفر يرسل: {"message": {...}}
            if (messageData.containsKey('message')) {
              final messageJson = messageData['message'];

              // جلب الـ ID الخاص بك ديناميكياً (من Storage)
              final myId = sl<SharedPreferenceStorage>().sharedPreferences
                  .getInt('user_id');

              // 3. تحويل الـ JSON إلى Model وإضافته للـ Bloc
              final newMessage = MessagesModel.fromJson(messageJson, myId!);
              add(ReceiveNewMessage(newMessage));
            }
          } catch (e) {
            Logger().e("خطأ في معالجة رسالة السوكيت: $e");
          }
        },
      );
    }

    @override
    Future<void> close() {
      _currentChatChannel?.unsubscribe();
      return super.close();
    }

    // 1. تحميل المحادثة لأول مرة
    on<LoadMessages>((event, emit) async {
      emit(state.copyWith(status: ChatStatus.loading));
      final result = await getMyMessagesUsecase.getMyMessage(
        recevier: event.receiverId,
      );
      result.fold(
        (l) {
          Logger().i(l.message);
          emit(
            state.copyWith(
              status: ChatStatus.failure,
              errorMessage: l.message.toString(),
            ),
          );
        },
        (r) {
          emit(
            state.copyWith(
              status: ChatStatus.success,
              messages: r.messages,
              hasReachedMax: r.currentPage >= r.lastPage,
              currentPage: 1,
              canChat: true,
            ),
          );
          initSocketListing(1); //conenction id
        },
      );
      // try {
      //   final response = await chatRepo.fetchMessages(
      //     event.receiverId,
      //     page: 1,
      //   );
      // if (!response.canChat) {
      //   emit(state.copyWith(status: ChatStatus.notConnected, canChat: false));
      //   return;
      // }
      // final messages = response.paginationData!.messages;
      //Logger().i(messages);
      // تفعيل الـ Socket بمجرد الحصول على الـ connection_id من السيرفر
      //  _listenToChatChannel(response.connectionId!);

      // } catch (e) {
    });

    //   // 2. تحميل رسائل إضافية (Load More)
    //   on<LoadMoreMessages>((event, emit) async {
    //     if (state.hasReachedMax || state.status == ChatStatus.loadMoreLoading)
    //       return;

    //     emit(state.copyWith(status: ChatStatus.loadMoreLoading));
    //     try {
    //       final nextPage = state.currentPage + 1;
    //       final response = await chatRepo.fetchMessages(
    //         event.receiverId,
    //         page: nextPage,
    //       );

    //       emit(
    //         state.copyWith(
    //           status: ChatStatus.success,
    //           messages: List.of(state.messages)
    //             ..addAll(response.paginationData!.messages),
    //           hasReachedMax:
    //               response.paginationData!.currentPage >=
    //               response.paginationData!.lastPage,
    //           currentPage: nextPage,
    //         ),
    //       );
    //     } catch (e) {
    //       emit(
    //         state.copyWith(status: ChatStatus.success),
    //       ); // نعود للنجاح مع المحافظة على الرسائل القديمة
    //     }
    //   });

    //   // 3. إرسال رسالة (Optimistic Update)
    on<SendMessage>((event, emit) async {
      // 1. إنشاء الرسالة المؤقتة بـ ID كبير (الذي يسبب ظهور الـ Loading)
      final tempId = DateTime.now().millisecondsSinceEpoch;
      final tempMessage = MessagesModel(
        id: tempId,
        connectionId: 0,
        senderId: currentUserId!,
        message: event.text,
        type: 'text',
        createdAt: DateTime.now(),
        isMe: true,
      );

      // 2. تحديث الواجهة فوراً (Optimistic UI)
      emit(
        state.copyWith(
          messages: List.of(state.messages)..insert(0, tempMessage),
        ),
      );

      // 3. إرسال الرسالة للسيرفر
      final result = await sendMessageUsecase.sendMessage(
        receiver: event.receiverId,
        text: event.text,
      );

      result.fold(
        (l) {
          // في حالة الفشل: يمكنك إما حذف الرسالة أو تعليمها بعلامة خطأ
          // سأقوم هنا بحذفها من القائمة
          final updatedMessages = List.of(state.messages)
            ..removeWhere((m) => m.id == tempId);
          emit(state.copyWith(messages: updatedMessages));

          // يمكنك إرسال Error State هنا إذا أردت
        },
        (realMessage) {
          // 4. في حالة النجاح: استبدال الرسالة المؤقتة بالرسالة الحقيقية القادمة من السيرفر
          // الـ realMessage الآن تحمل ID حقيقي (مثلاً 50)، لذا سيتغير الـ UI تلقائياً لعلامة الصح

          final updatedMessages = state.messages.map((m) {
            return m.id == tempId ? realMessage.copyWith(isMe: true) : m;
          }).toList();
          Logger().i(updatedMessages.length);
          emit(state.copyWith(messages: updatedMessages));
        },
      );
    });

    on<ReceiveNewMessage>((event, emit) {
      if (event.message.senderId != currentUserId) {
        final updatedMessages = List.of(state.messages)
          ..insert(0, event.message);
        emit(state.copyWith(messages: updatedMessages));
      }
    });
  }
}
