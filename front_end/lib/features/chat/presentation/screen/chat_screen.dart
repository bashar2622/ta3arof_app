import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/features/chat/domain/entity/chat_screen_entity.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_event.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_state.dart';
import 'package:ta3arof/features/chat/presentation/screen/empty_chat_screen.dart';
import 'package:ta3arof/features/chat/presentation/widgets/chat_input_field.dart';
import 'package:ta3arof/shared/widgets/custom_app_empty_state.dart';

class ChatRoomScreen extends StatefulWidget {
  final ChatScreenEntity data;
  const ChatRoomScreen({super.key, required this.data});

  @override
  State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  @override
  void initState() {
    super.initState();
    // بدء تحميل الرسائل فور دخول الشاشة
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ChatBloc>()..add(LoadMessages(widget.data.id)),
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: CachedNetworkImageProvider(
                  '${EndPoint.images}${widget.data.avatar}',
                ),
              ),
              const SizedBox(width: 12),
              Text(widget.data.name),
            ],
          ),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('${AppConstantce.images}chat_background.jpg'),
              opacity: 0.05,
              repeat: ImageRepeat.repeat,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<ChatBloc, ChatState>(
                  builder: (context, state) {
                    if (state.status == ChatStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.status == ChatStatus.notConnected) {
                      return _NotConnectedState(
                        name: widget.data.name,
                        onSendRequest: () {
                          // send ta3arof request
                        },
                      );
                    }
                    if (state.status == ChatStatus.failure) {
                      return AppEmptyState(
                        title: "حدث خطأ",
                        message:
                            state.errorMessage ?? "لا يمكن فتح المحادثة الآن",
                        icon: Icons.wifi_off,
                        iconColor: Colors.red,
                        buttonText: "إعادة المحاولة",
                        onAction: () {
                          context.read<ChatBloc>().add(
                            LoadMessages(widget.data.id),
                          );
                        },
                      );
                    }
                    if (state.messages.isEmpty) {
                      return _EmptyChatState(
                        name: widget.data.name,
                        id: widget.data.id,
                      );
                    }
                    if (state.status == ChatStatus.success) {
                      return Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              reverse: true,
                              padding: const EdgeInsets.all(15),
                              itemCount: state.messages.length,
                              itemBuilder: (context, index) {
                                final message = state.messages[index];
                                return ChatBubble(
                                  index: index,
                                  message: message.message ?? "",
                                  isMe: message.isMe,
                                  time:
                                      "${message.createdAt.hour}:${message.createdAt.minute}",
                                  // نمرر حالة الرسالة (هل هي وهمية/مؤقتة أم حقيقية)
                                  isSending:
                                      message.id >
                                      9999999999, // شرط بسيط للرسائل المؤقتة (Timestamp)
                                );
                              },
                            ),
                          ),
                          ChatInputField(receiverId: widget.data.id),
                        ],
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),
              ),
              // حقل الإدخال
            ],
          ),
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final String time;
  final int index;
  final bool isSending;

  const ChatBubble({
    super.key,
    required this.index,
    required this.message,
    required this.isMe,
    required this.time,
    this.isSending = false,
  });

  @override
  Widget build(BuildContext context) {
    // حساب التأخير بشكل ذكي: لا يتجاوز 600ms مهما كان عدد الرسائل
    final delay = Duration(milliseconds: (index % 10) * 100);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child:
          Container(
                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isMe ? const Color(0xFFDCF8C6) : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(15),
                    topRight: const Radius.circular(15),
                    bottomLeft: Radius.circular(isMe ? 15 : 0),
                    bottomRight: Radius.circular(isMe ? 0 : 15),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      message,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                        if (isMe) ...[
                          const SizedBox(width: 4),
                          isSending
                              ? const SizedBox(
                                  width: 10,
                                  height: 10,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1,
                                  ),
                                )
                              : const Icon(
                                  Icons.done_all,
                                  size: 14,
                                  color: Colors.blue,
                                ),
                        ],
                      ],
                    ),
                  ],
                ),
              )
              // إضافة الأنيميشن هنا
              .animate()
              .fade(duration: 400.ms, delay: delay)
              .slideY(
                begin: 0.2,
                end: 0,
                curve: Curves.easeOutQuad,
              ) // حركة من الأسفل للأعلى
              .scale(
                begin: const Offset(0.8, 0.8),
                end: const Offset(1, 1),
              ), // تكبير بسيط
    );
  }
}

class _NotConnectedState extends StatelessWidget {
  final String name;
  final VoidCallback onSendRequest;

  const _NotConnectedState({required this.name, required this.onSendRequest});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline, size: 80, color: Colors.grey[400]),

            const SizedBox(height: 20),

            Text(
              "لا يمكنك مراسلة $name الآن",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "يجب إرسال طلب تعارف أولاً وانتظار القبول",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: onSendRequest,
              icon: const Icon(Icons.person_add),
              label: const Text("إرسال طلب تعارف"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyChatState extends StatelessWidget {
  final int id;
  final String name;

  const _EmptyChatState({required this.name, required this.id});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat_bubble_outline, size: 80, color: Colors.grey[400]),

          const SizedBox(height: 16),

          Text(
            "ابدأ المحادثة مع $name 👋",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            "أرسل أول رسالة وابدأ التعارف الآن",
            style: TextStyle(color: Colors.grey[600]),
          ),
          ChatInputField(receiverId: id),
        ],
      ),
    );
  }
}
