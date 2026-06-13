import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';

abstract class ChatEvent {}

class LoadMessages extends ChatEvent {
  final int receiverId; // نستخدم الـ ID للمستخدم الآخر
  LoadMessages(this.receiverId);
}

class LoadMoreMessages extends ChatEvent {
  final int receiverId;
  LoadMoreMessages(this.receiverId);
}

class SendMessage extends ChatEvent {
  final String text;
  final int receiverId;
  SendMessage(this.text, this.receiverId);
}

class ReceiveNewMessage extends ChatEvent {
  final MessagesModel message;
  ReceiveNewMessage(this.message);
}
