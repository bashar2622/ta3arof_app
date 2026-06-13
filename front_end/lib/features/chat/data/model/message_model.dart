class MessageModel {
  final int id;
  final int senderId;
  final String text;
  final DateTime createdAt;
  final bool isMe; // نحددها برمجياً بمقارنة senderId مع Auth User ID

  MessageModel({
    required this.id,
    required this.senderId,
    required this.text,
    required this.createdAt,
    required this.isMe,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json, int currentUserId) {
    return MessageModel(
      id: json['id'],
      senderId: json['sender_id'],
      text: json['message'],
      createdAt: DateTime.parse(json['created_at']),
      isMe: json['sender_id'] == currentUserId,
    );
  }
}
