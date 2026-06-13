import 'package:ta3arof/data/models/achievement_badge_model.dart';

class HomeModel {
  final int currentPage;
  final List<UserDetailsModel> data;
  final int lastPage;
  final int total;
  final int perPage;
  final String? nextPageUrl;
  final String? prevPageUrl;
  final String path;
  final int serverTime;

  HomeModel({
    required this.currentPage,
    required this.data,
    required this.lastPage,
    required this.total,
    required this.perPage,
    this.nextPageUrl,
    this.prevPageUrl,
    required this.path,
    required this.serverTime,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      serverTime: json['server_time'] ?? 0,
      currentPage: json['current_page'],
      data: List<UserDetailsModel>.from(
        json['data'].map((e) => UserDetailsModel.fromJson(e)),
      ),
      lastPage: json['last_page'],
      total: json['total'],
      perPage: json['per_page'],
      nextPageUrl: json['next_page_url'] ?? '',
      prevPageUrl: json['prev_page_url'] ?? '',
      path: json['path'],
    );
  }
}

class UserDetailsModel {
  final int id;
  final int lastSeen;
  final String email;
  final String role;
  final String status;
  final String plan;
  final bool isPremium;
  final List<BadgeModel> badges;
  final ProfileModel? profile;
  final List<InterestModel> interests;

  UserDetailsModel({
    required this.id,
    required this.email,
    required this.badges,
    required this.lastSeen,
    required this.role,
    required this.status,
    required this.plan,
    required this.isPremium,
    this.profile,
    required this.interests,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      role: json['role'] ?? 'user',
      status: json['status'] ?? '',
      badges:
          (json['achievement_badges'] as List?)
              ?.map((b) => BadgeModel.fromJson(b))
              .toList() ??
          [],
      plan: json['plan'] ?? 'free',
      // تحويل int القادم من الباكيند (0 أو 1) إلى bool في دارت
      isPremium: json['is_premium'] == 1 || json['is_premium'] == true,
      // معالجة البروفايل في حال كان null
      profile: json['profile'] != null
          ? ProfileModel.fromJson(json['profile'])
          : null,
      lastSeen: json['last_seen'] ?? 0,

      // معالجة قائمة الاهتمامات
      interests: json['interests'] == null
          ? []
          : List<InterestModel>.from(
              json['interests'].map((e) => InterestModel.fromJson(e)),
            ).toList(),
    );
  }
}

class ProfileModel {
  final int id;
  final String name;
  final String avatar;
  final String bio;
  final String gender;
  final String birthdate;
  final int profileStep;
  final String country;
  final String city;
  final double long;
  final double lat;
  final String countryCode;
  final bool isVip;
  final bool isBoosted;
  final bool isStealth;
  final bool canSeeLikes;
  final int streakFreezes;
  final int points;
  final int coins;
  final int userJoiniggAt;
  ProfileModel({
    required this.points,
    required this.coins,
    required this.isVip,
    required this.isBoosted,
    required this.isStealth,
    required this.canSeeLikes,
    required this.streakFreezes,
    required this.id,
    required this.name,
    required this.avatar,
    required this.bio,
    required this.gender,
    required this.birthdate,
    required this.profileStep,
    required this.country,
    required this.city,
    required this.long,
    required this.lat,
    required this.countryCode,
    required this.userJoiniggAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      isVip: json['is_vip'] ?? false,
      points: json['points'],
      coins: json['coins'],
      isBoosted: json['is_boosted'] ?? false,
      isStealth: json['is_stealth'] ?? false,
      canSeeLikes: json['can_see_likes'] ?? false,
      streakFreezes: json['streak_freezes'] ?? 0,
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      countryCode: json['country_code'] ?? '',
      lat: json['lat'] ?? '0.0',
      long: json['long'] ?? ' 0.0',
      id: json['id'] ?? 0,
      name: json['name'] ?? 'مستخدم جديد',
      avatar: json['avatar'] ?? '', // يمكنك وضع رابط صورة افتراضية هنا
      bio: json['bio'] ?? '',
      gender: json['gender'] ?? '',
      birthdate: json['birthdate'] ?? '',
      profileStep: json['profile_step'] ?? 0,
      userJoiniggAt: (json['created_at']),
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
