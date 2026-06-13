import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';

class ChatResponseModel {
  final String status;
  final bool canChat;
  final int? connectionId;
  final ChatPaginationData? paginationData;

  ChatResponseModel({
    required this.status,
    required this.canChat,
    this.connectionId,
    this.paginationData,
  });

  factory ChatResponseModel.fromJson(
    Map<String, dynamic> json,
    int currentUser,
  ) {
    return ChatResponseModel(
      status: json['status'],
      canChat: json['can_chat'],
      connectionId: json['connection_id'],
      // نعالج الـ pagination data فقط إذا كان النجاح حليفنا
      paginationData: json['data'] != null && json['data'] is Map
          ? ChatPaginationData.fromJson(json['data'], currentUser)
          : null,
    );
  }
}

class ChatPaginationData {
  final int currentPage;
  final List<MessagesModel> messages;
  final int lastPage;
  final int total;
  final String? nextPageUrl;

  ChatPaginationData({
    required this.currentPage,
    required this.messages,
    required this.lastPage,
    required this.total,
    this.nextPageUrl,
  });

  factory ChatPaginationData.fromJson(
    Map<String, dynamic> json,
    int currentuser,
  ) {
    return ChatPaginationData(
      currentPage: json['current_page'],
      messages: (json['data'] as List)
          .map((m) => MessagesModel.fromJson(m, currentuser))
          .toList(),
      lastPage: json['last_page'],
      total: json['total'],
      nextPageUrl: json['next_page_url'],
    );
  }
}

class MessagesModel {
  final int id;
  final int connectionId;
  final int senderId;
  final String? message;
  final String type;
  final String? filePath;
  final DateTime createdAt;
  final bool isMe; // سنحددها لاحقاً بناءً على الـ Auth User ID

  MessagesModel({
    required this.id,
    required this.connectionId,
    required this.senderId,
    this.message,
    required this.type,
    this.filePath,
    required this.createdAt,
    this.isMe = false,
  });

  factory MessagesModel.fromJson(Map<String, dynamic> json, int currentUser) {
    return MessagesModel(
      id: json['id'],
      connectionId: json['connection_id'],
      senderId: json['sender_id'],
      message: json['message'],
      type: json['type'] ?? 'text',
      filePath: json['file_path'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      // افتراضياً false، ويتم تحديثها في الـ Repository أو الـ Bloc
      isMe: json['sender_id'] == currentUser,
    );
  }

  // دالة مساعدة لنسخ الكائن مع تعديل ملكية الرسالة
  MessagesModel copyWith({bool? isMe}) {
    return MessagesModel(
      id: id,
      connectionId: connectionId,
      senderId: senderId,
      message: message,
      type: type,
      filePath: filePath,
      createdAt: createdAt,
      isMe: isMe ?? this.isMe,
    );
  }

  final myId = sl<SharedPreferenceStorage>().sharedPreferences.getInt(
    'user_id',
  );
}
