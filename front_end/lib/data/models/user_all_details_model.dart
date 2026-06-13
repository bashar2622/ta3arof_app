import 'package:ta3arof/data/models/achievement_badge_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';

class UserAllDetailsModel {
  final int id;
  final String email;
  final String role;
  final String status;
  final String plan;
  final bool isPremium;
  final List<BadgeModel> badges;
  final List<InterestModel> interests;
  final ProfileModel? profile;

  UserAllDetailsModel({
    required this.id,
    required this.email,
    required this.role,
    required this.status,
    required this.plan,
    required this.isPremium,
    this.profile,
    required this.interests,
    required this.badges,
  });
  factory UserAllDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserAllDetailsModel(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      role: json['role'] ?? 'user',
      status: json['status'] ?? '',
      plan: json['plan'] ?? 'free',
      isPremium: json['is_premium'] == 1 || json['is_premium'] == true,
      profile: json['profile'] != null
          ? ProfileModel.fromMap(json['profile'])
          : ProfileModel.empty(),
      interests: (json['interests'] as List? ?? [])
          .where((i) => i != null)
          .map((i) => InterestModel.fromJson(i as Map<String, dynamic>))
          .toList(),
      badges: (json['achievement_badges'] as List? ?? [])
          .where((b) => b != null)
          .map((b) => BadgeModel.fromJson(b as Map<String, dynamic>))
          .toList(),
    );
  }
  factory UserAllDetailsModel.empty() {
    return UserAllDetailsModel(
      id: 0,
      email: '',
      role: 'user',
      status: 'active',
      plan: 'trial',
      isPremium: false,
      interests: [],
      profile: ProfileModel.empty(),
      badges: [],
    );
  }
}

class InterestModel {
  final int id;
  final String name;

  InterestModel({required this.id, required this.name});

  factory InterestModel.fromJson(Map<String, dynamic> json) {
    return InterestModel(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
}
