import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';

class UserChatModel {
  final int id;
  final int commonInterestsCount;
  final ActorModel? actor;
  final String lastMessageId;
  final String lastActivityAt;

  UserChatModel({
    required this.id,
    required this.commonInterestsCount,
    required this.actor,
    required this.lastMessageId,
    required this.lastActivityAt,
  });

  factory UserChatModel.fromJson(Map<String, dynamic> data) {
    return UserChatModel(
      id: data['id'] ?? 1,
      commonInterestsCount: data['common_interests_count'] ?? 2,
      actor: ActorModel.fromJson(data['user']),
      lastMessageId: data['last_message'],
      lastActivityAt: data['last_activity_at'] ?? DateTime.now().toString(),
    );
  }
}
