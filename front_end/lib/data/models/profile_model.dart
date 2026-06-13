import 'package:equatable/equatable.dart';

class ProfileModel extends Equatable {
  final String name;
  final String gender;
  final DateTime birthdate;
  final String bio;
  final String avatar;
  final int profileStep;
  final String country;
  final String city;
  final double long;
  final double lat;
  final String identifier;
  final String countryCode;
  final bool isVip;
  final bool isBoosted;
  final bool isStealth;
  final bool canSeeLikes;
  final int streakFreezes;
  final int points;
  final int coins;
  const ProfileModel({
    required this.points,
    required this.coins,
    required this.isVip,
    required this.isBoosted,
    required this.isStealth,
    required this.canSeeLikes,
    required this.streakFreezes,
    required this.identifier,
    required this.country,
    required this.city,
    required this.long,
    required this.lat,
    required this.countryCode,
    required this.name,
    required this.gender,
    required this.birthdate,
    required this.bio,
    required this.avatar,
    required this.profileStep,
  });

  /// ===============================
  /// From Json
  /// ===============================
  factory ProfileModel.fromMap(Map<String, dynamic> json) {
    //double.tryParse(json['lat'].toString()) ?? 0.0,
    return ProfileModel(
      city: json['city'] ?? '',
      identifier: json['identifier'] ?? '',
      country: json['country'] ?? '',
      countryCode: json['country_code'] ?? '',
      lat: double.tryParse(json['lat'].toString()) ?? 0.0,
      long: double.tryParse(json['lomg'].toString()) ?? 0.0,
      name: json['name'] ?? '',
      gender: json['gender'] ?? '',
      birthdate: json['birthdate'] == null
          ? DateTime.now()
          : DateTime.parse(json['birthdate']),
      bio: json['bio'] ?? '',
      avatar: json['avatar'] ?? '',
      profileStep: json['profile_step'] ?? 0,
      isVip: json['is_vip'] ?? false,
      points: json['points'],
      coins: json['coins'],
      isBoosted: json['is_boosted'] ?? false,
      isStealth: json['is_stealth'] ?? false,
      canSeeLikes: json['can_see_likes'] ?? false,
      streakFreezes: json['streak_freezes'] ?? 0,
    );
  }
  factory ProfileModel.empty() {
    return ProfileModel(
      identifier: '',
      country: '',
      countryCode: '',
      lat: 0.0,
      long: 0.0,
      city: '',
      name: '',
      gender: 'other',
      birthdate: DateTime.now(),
      bio: '',
      avatar: '',
      profileStep: 0,
      isVip: false,
      isBoosted: false,
      isStealth: false,
      canSeeLikes: false,
      streakFreezes: 0,
      points: 0,
      coins: 0,
    );
  }

  /// ===============================
  /// To Json
  /// ===============================
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'gender': gender,
      'birthdate': birthdate.toIso8601String(),
      'bio': bio,
      'avatar': avatar,
      'profile_step': profileStep,
    };
  }

  /// ===============================
  /// Copy With
  /// ===============================
  ProfileModel copyWith({
    String? name,
    String? gender,
    DateTime? birthdate,
    String? bio,
    String? avatar,
    int? profileStep,
    String? city,
    String? country,
    String? countryCode,
    double? long,
    String? identifier,
    double? lat,
    bool? isVip,
    bool? isBoosted,
    bool? isStealth,
    bool? canSeeLikes,
    int? streakFreezes,
    int? points,
    int? coins,
  }) {
    return ProfileModel(
      coins: coins ?? this.coins,
      points: points ?? this.points,
      identifier: identifier ?? this.identifier,
      city: city ?? this.city,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      lat: lat ?? this.lat,
      long: long ?? this.long,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      birthdate: birthdate ?? this.birthdate,
      bio: bio ?? this.bio,
      avatar: avatar ?? this.avatar,
      profileStep: profileStep ?? this.profileStep,
      isVip: isVip ?? this.isVip,
      isBoosted: isBoosted ?? this.isBoosted,
      isStealth: isStealth ?? this.isStealth,
      canSeeLikes: canSeeLikes ?? this.canSeeLikes,
      streakFreezes: streakFreezes ?? this.streakFreezes,
    );
  }

  /// ===============================
  /// Calculate Age (بدون تخزينه)
  /// ===============================
  int get age {
    // إذا كان التاريخ هو تاريخ اليوم تماماً، يعني لسه ما تسجل
    if (birthdate.year == DateTime.now().year &&
        birthdate.month == DateTime.now().month &&
        birthdate.day == DateTime.now().day) {
      return 0;
    }

    final today = DateTime.now();
    int age = today.year - birthdate.year;
    if (today.month < birthdate.month ||
        (today.month == birthdate.month && today.day < birthdate.day)) {
      age--;
    }

    return age;
  }

  @override
  List<Object?> get props => [
    name,
    gender,
    birthdate,
    bio,
    avatar,
    profileStep,
  ];
}
