import 'package:shared_preferences/shared_preferences.dart';

class StreakLocalService {
  final SharedPreferences prefs;

  StreakLocalService(this.prefs);

  static const _key = "last_check_in";

  String? getLastCheckIn() {
    return prefs.getString(_key);
  }

  Future<void> saveTodayCheckIn() async {
    final today = DateTime.now().toString().substring(0, 10);
    await prefs.setString(_key, today);
  }
}
