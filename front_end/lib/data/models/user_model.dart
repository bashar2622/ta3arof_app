// lib/models/user_model.dart
import 'package:ta3arof/data/models/token_model.dart';
import 'package:ta3arof/data/models/profile_model.dart';

class UserModel {
  final UserData userModel;
  final TokenPairModel tokenPair;

  UserModel({required this.userModel, required this.tokenPair});
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userModel: UserData.fromJson(json['user']),
      tokenPair: TokenPairModel.fromJson(json['token']),
    );
  }
}

enum ProfileStatus {
  inCompleteNameOrBirthdateOrGender,
  inCompleteAvavtarOrBio,
  inCompleteInterests,
  completeed,
  unKnown,
}

class UserData {
  final int id;
  final String email;
  final String? role; // خليهم nullable عشان الأمان
  final String? status;
  final String? plan;
  final int trialEndsAt;
  final int currentTime;
  final bool isPremium;
  final ProfileModel profileModel;

  UserData({
    required this.profileModel,
    required this.id,
    required this.trialEndsAt,
    required this.currentTime,

    required this.email,
    this.role,
    this.status,
    this.plan,
    required this.isPremium,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      currentTime: json['current_time'] ?? 0,
      // تأكد أن json['profile'] ليس نول قبل الاستدعاء
      profileModel: json['profile'] != null
          ? ProfileModel.fromMap(json['profile'])
          : ProfileModel.empty(), // لازم يكون عندك دالة empty بالموديل
      id: json['id'] ?? 0,
      trialEndsAt: json['trial_ends_at'],
      email: json['email'] ?? '',
      role: json['role']?.toString() ?? 'user',
      status: json['status']?.toString() ?? 'active',
      plan: json['plan']?.toString() ?? 'trial',
      // الطريقة الأضمن لتحويل الـ bool
      isPremium: json['is_premium'] == true,
    );
  }
}
  // ProfileStatus get statuss {
  //   switch (profileStep) {
  //     case 0:
  //       return ProfileStatus.inCompleteNameOrBirthdateOrGender;
  //     case 1:
  //       return ProfileStatus.inCompleteAvavtarOrBio;
  //     case 2:
  //       return ProfileStatus.inCompleteInterests;
  //     case 3:
  //       return ProfileStatus.completeed;
  //     default:
  //       return ProfileStatus.unKnown;
  //   }
  // }



