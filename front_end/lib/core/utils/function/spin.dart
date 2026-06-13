import 'package:shared_preferences/shared_preferences.dart';

class Spin {
  static Future<bool> canUserSpin() async {
    final prefs = await SharedPreferences.getInstance();
    String? lastSpinDate = prefs.getString('last_spin');
    String today = DateTime.now().toIso8601String().substring(
      0,
      10,
    ); // YYYY-MM-DD

    if (lastSpinDate == today) {
      return false; // استخدمها اليوم بالفعل
    }
    return true;
  }

  static void markAsSpun() async {
    final prefs = await SharedPreferences.getInstance();
    String today = DateTime.now().toIso8601String().substring(0, 10);
    await prefs.setString('last_spin', today);
  }
}
