import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/features/chat/presentation/bloc/chat_event.dart';
import '../bloc/chat_bloc.dart'; // تأكد من المسار الصحيح

class ChatInputField extends StatefulWidget {
  final int receiverId; // نحتاج معرف المستقبل لإرسال الرسالة له

  const ChatInputField({super.key, required this.receiverId});

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _onSendMessage() {
    final text = _messageController.text.trim();
    if (text.isNotEmpty) {
      // إرسال الحدث للـ Bloc
      context.read<ChatBloc>().add(SendMessage(text, widget.receiverId));

      // مسح الحقل فوراً (لإعطاء شعور بالسرعة)
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      color: Colors.transparent,
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _messageController, // ربط المتحكم
                onSubmitted: (_) =>
                    _onSendMessage(), // الإرسال عند ضغط Enter في الكيبورد
                decoration: const InputDecoration(
                  hintText: "اكتب رسالة...",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon: Icon(
                    Icons.emoji_emotions_outlined,
                    color: Colors.grey,
                  ),
                  suffixIcon: Icon(Icons.camera_alt, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 15,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: Theme.of(
              context,
            ).primaryColor, // استخدم لون التطبيق الأساسي
            radius: 24,
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: _onSendMessage, // استدعاء دالة الإرسال
            ),
          ),
        ],
      ),
    );
  }
}
