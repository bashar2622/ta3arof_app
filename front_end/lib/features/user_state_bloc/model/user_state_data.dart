class UserStateData {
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
  final String serverTime;
  final String vipReminingUntil;

  UserStateData({
    required this.vipReminingUntil,
    required this.points,
    required this.serverTime,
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

  factory UserStateData.fromJson(Map<String, dynamic> json) {
    return UserStateData(
      // معالجة الحقول البوليانية
      isVip: json['is_vip'] == true || json['is_vip'] == 1,
      isBoosted: json['is_boosted'] == true || json['is_boosted'] == 1,
      isStealth: json['is_stealth'] == true || json['is_stealth'] == 1,
      canSeeLikes: json['can_see_likes'] == true || json['can_see_likes'] == 1,

      // معالجة النصوص (إضافة .toString() للأمان)
      serverTime: json['server_time']?.toString() ?? '',

      // هنا الخطأ المحتمل: إذا كانت الساعات رقم، نحولها لنص لأن الحقل String
      vipReminingUntil: json['vip_remaining_hours']?.toString() ?? '',

      city: json['city']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
      countryCode: json['country_code']?.toString() ?? '',
      name: json['name']?.toString() ?? 'مستخدم جديد',
      avatar: json['avatar']?.toString() ?? '',
      bio: json['bio']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      birthdate: json['birthdate']?.toString() ?? '',

      // معالجة الأرقام (استخدام num ثم toInt لضمان الأمان)
      points: (json['points'] as num? ?? 0).toInt(),
      coins: (json['coins'] as num? ?? 0).toInt(),
      streakFreezes: (json['streak_freezes'] as num? ?? 0).toInt(),
      id: (json['id'] as num? ?? 0).toInt(),
      profileStep: (json['profile_step'] as num? ?? 0).toInt(),

      // هنا الخطأ الرئيسي الثاني: created_at غالباً String
      // إذا كنت تريده int، يجب أن يرسله السيرفر كـ Timestamp
      // سأقوم بتحويله لـ int بطريقة آمنة
      userJoiniggAt: json['created_at'] is int
          ? json['created_at']
          : 0, // أو استبدله بـ String في الكلاس إذا كان تاريخاً
      // معالجة الأرقام العشرية
      lat: (json['lat'] as num? ?? 0.0).toDouble(),
      long: (json['long'] as num? ?? 0.0).toDouble(),
    );
  }
}
