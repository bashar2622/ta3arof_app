part of 'userstate_bloc.dart';

class UserState {
  final int id;
  final String name;
  final String avatar;
  final String bio;
  final String gender;
  final String age;

  // ميزات الـ VIP
  final bool isVip;
  final bool isBoosted;
  final bool isStealth;
  final bool canSeeLikes;
  final int points;
  final int coins;
  final String serverTime;
  final String vipUntil;
  // حالة التحميل
  final bool isLoading;

  UserState({
    this.vipUntil = '',
    this.serverTime = '',
    this.id = 0,
    this.name = '',
    this.avatar = '',
    this.bio = '',
    this.gender = '',
    this.age = '',
    this.isVip = false,
    this.isBoosted = false,
    this.isStealth = false,
    this.canSeeLikes = false,
    this.points = 0,
    this.coins = 0,
    this.isLoading = false,
  });

  UserState copyWith({
    String? vipUntil,
    String? serverTime,
    int? id,
    String? name,
    String? avatar,
    String? bio,
    String? gender,
    String? age,
    bool? isVip,
    bool? isBoosted,
    bool? isStealth,
    bool? canSeeLikes,
    int? points,
    int? coins,
    bool? isLoading,
  }) {
    return UserState(
      serverTime: serverTime ?? this.serverTime,
      vipUntil: vipUntil ?? this.vipUntil,
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      isVip: isVip ?? this.isVip,
      isBoosted: isBoosted ?? this.isBoosted,
      isStealth: isStealth ?? this.isStealth,
      canSeeLikes: canSeeLikes ?? this.canSeeLikes,
      points: points ?? this.points,
      coins: coins ?? this.coins,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
