import 'package:ta3arof/features/home/data/models/home_model.dart';

class CachedUserModel {
  final int id;
  final String name;
  final String avatar;
  final String bio;
  final List<String> interests;

  CachedUserModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.bio,
    required this.interests,
  });

  factory CachedUserModel.fromUser(UserDetailsModel user) {
    return CachedUserModel(
      id: user.id,
      name: user.profile?.name ?? '',
      avatar: user.profile?.avatar ?? '',
      bio: user.profile?.bio ?? '',
      interests: user.interests.map((e) => e.name).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'bio': bio,
      'interests': interests,
    };
  }

  factory CachedUserModel.fromJson(Map<String, dynamic> json) {
    return CachedUserModel(
      id: json['id'],
      name: json['name'],
      avatar: json['avatar'],
      bio: json['bio'],
      interests: List<String>.from(json['interests']),
    );
  }
}
