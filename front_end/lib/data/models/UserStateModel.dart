import 'package:equatable/equatable.dart';

class Userstatemodel extends Equatable {
  final String name;
  final String gender;
  final DateTime birthdate;
  final String bio;
  final String avatar;
  final int profileStep;
  final String country;
  final String city;
  final String long;
  final String lat;
  final String identifier;
  final String countryCode;
  final bool isVip;
  final bool isBoosted;
  final bool isStealth;
  final bool canSeeLikes;
  final int streakFreezes;
  final int points;
  final int userId;
  final int coins;
  const Userstatemodel({
    required this.userId,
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
  factory Userstatemodel.fromMap(Map<String, dynamic> json) {
    //double.tryParse(json['lat'].toString()) ?? 0.0,
    return Userstatemodel(
      city: json['city'] ?? '',
      userId: json['user_id'],
      identifier: json['identifier'] ?? '',
      country: json['country'] ?? '',
      countryCode: json['country_code'] ?? '',
      lat: json['lat'],
      long: json['long'],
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
  factory Userstatemodel.empty() {
    return Userstatemodel(
      identifier: '',
      userId: 0,
      country: '',
      countryCode: '',
      lat: ' 0.0',
      long: '0.0',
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

  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}
