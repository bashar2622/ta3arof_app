import 'package:ta3arof/core/constantse/api_end_points.dart';

class NotificationPagination {
  final List<NotificationModel> notifications;
  final int currentPage;
  final int lastPage;

  NotificationPagination({
    required this.notifications,
    required this.currentPage,
    required this.lastPage,
  });

  factory NotificationPagination.fromJson(Map<String, dynamic> json) {
    // نصل إلى json['data']['data'] لأن الـ API يلف الترقيم داخل 'data' الكبيرة
    var list = json['data'] as List;
    return NotificationPagination(
      notifications: list.map((e) => NotificationModel.fromJson(e)).toList(),
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
    );
  }
}

class NotificationModel {
  final String id;
  final String type;
  final String message;
  final bool isRead;
  final String createdAt;
  final int actorId;
  final String actorAvatar;
  final String timeAgo;

  NotificationModel({
    required this.id,
    required this.type,
    required this.message,
    required this.isRead,
    required this.createdAt,
    required this.actorId,
    required this.actorAvatar,
    required this.timeAgo,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      type: json['type'] ?? 'general',
      message: json['message'] ?? '',
      isRead: json['is_read'] ?? false,
      createdAt: (json['created_at']),
      actorId: json['actor_id'] ?? 0,
      actorAvatar: json['actor_avatar'] ?? '',
      timeAgo: json['time_ago'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'message': message,
      'is_read': isRead,
      'created_at': createdAt, // ✅ ISO DATE ONLY
      'actor_id': actorId,
      'actor_avatar': actorAvatar,
      'time_ago': timeAgo,
    };
  }

  // مساعد للحصول على رابط الصورة الكامل
  String? get fullAvatarUrl {
    return "${EndPoint.images}$actorAvatar";
  }
}

class UserNotifModel {
  final int id;

  UserNotifModel({required this.id});

  factory UserNotifModel.fromJson(Map<String, dynamic> json) {
    return UserNotifModel(id: json['id']);
  }
}

class ActorModel {
  final int id;
  final String? name;
  final String? avatar;

  ActorModel({required this.id, this.name, this.avatar});

  factory ActorModel.fromJson(Map<String, dynamic> json) {
    return ActorModel(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
    );
  }

  /// useful helper for full image url
  String? get fullAvatarUrl {
    if (avatar == null) return null;
    return "${EndPoint.images} $avatar";
  }
}

class NotificationItem {
  final String? section;
  final NotificationModel? notification;

  NotificationItem.section(this.section) : notification = null;
  NotificationItem.item(this.notification) : section = null;
}
