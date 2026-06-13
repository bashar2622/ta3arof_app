import 'package:ta3arof/features/chat/data/model/my_chat_moder.dart';

enum ChatStatus {
  initial,
  loading,
  success,
  failure,
  loadMoreLoading,
  notConnected,
}

class ChatState {
  final List<MessagesModel> messages;
  final ChatStatus status;
  final String? errorMessage;
  final bool hasReachedMax; // للتحقق من وجود صفحات إضافية (Pagination)
  final int currentPage;
  final bool canChat; // المنطق الذي اتفقنا عليه بخصوص الـ Connection

  ChatState({
    this.messages = const [],
    this.status = ChatStatus.initial,
    this.errorMessage,
    this.hasReachedMax = false,
    this.currentPage = 1,
    this.canChat = true,
  });

  ChatState copyWith({
    List<MessagesModel>? messages,
    ChatStatus? status,
    String? errorMessage,
    bool? hasReachedMax,
    int? currentPage,
    bool? canChat,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
      canChat: canChat ?? this.canChat,
    );
  }
}
