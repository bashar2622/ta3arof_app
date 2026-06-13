import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceStorage {
  final SharedPreferences sharedPreferences;
  SharedPreferenceStorage({required this.sharedPreferences});
  Future<void> saveProfileData({
    required String avatar,
    required int id,
    required String name,
    required String bio,
    required String gender,
    required String age,
    int? remainingSeconds,
    required bool isVip,
    required bool isBoosted,
    required bool isStealth,
    required bool canSeeLikes,
    required int points,
    required int coins,
    String? serverTime,
  }) async {
    final prefs = sharedPreferences;
    // Save profile data in SharedPreferences
    prefs.setString('avatar', avatar);
    prefs.setString('name', name);
    prefs.setString('bio', bio);
    prefs.setString('gender', gender);
    prefs.setString('age', age);
    prefs.setInt('user_id', id);
    remainingSeconds != null
        ? prefs.setInt('trial_ends_at', remainingSeconds)
        : null;
    serverTime != null && serverTime.isNotEmpty
        ? await prefs.setString('server_time', serverTime)
        : null;
    await prefs.setBool('is_vip', isVip);
    await prefs.setBool('is_boosted', isBoosted);
    await prefs.setBool('is_stealth', isStealth);
    await prefs.setBool('can_see_likes', canSeeLikes);

    // حفظ النقاط والعملات
    await prefs.setInt('points', points);
    await prefs.setInt('coins', coins);
  }

  bool get isVip => sharedPreferences.getBool('is_vip') ?? false;
  bool get isStealth => sharedPreferences.getBool('is_stealth') ?? false;
  String get userName => sharedPreferences.getString('name') ?? '';
  String get serverTime => sharedPreferences.getString('server_time') ?? '';

  int get userId => sharedPreferences.getInt('user_id') ?? 0;
  void clear() async {
    await sharedPreferences.clear();
  }
}
