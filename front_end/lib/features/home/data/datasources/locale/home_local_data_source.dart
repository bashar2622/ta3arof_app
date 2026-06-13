import 'dart:convert';

import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/features/home/data/models/cache_home_model.dart';

abstract class HomeLocalDataSource {
  Future<void> cacheUsers(int page, List<CachedUserModel> data);
  Future<List<CachedUserModel>> getCacheUsers(int page);
  Future<void> clearCache();
}

class HomeLocalDatSourceImpl implements HomeLocalDataSource {
  final SharedPreferenceStorage prefs;

  HomeLocalDatSourceImpl(this.prefs);

  String _key(int page) => "home_page_$page";

  /// 🔹 حفظ البيانات
  @override
  Future<void> cacheUsers(int page, List<CachedUserModel> data) async {
    final result = data.map((e) => e.toJson()).toList();

    await prefs.sharedPreferences.setString(_key(page), jsonEncode(result));
  }

  /// 🔹 جلب البيانات من الكاش
  @override
  Future<List<CachedUserModel>> getCacheUsers(int page) async {
    final jsonString = prefs.sharedPreferences.getString(_key(page));

    if (jsonString == null) return [];

    final List decoded = jsonDecode(jsonString);

    return decoded.map((e) => CachedUserModel.fromJson(e)).toList();
  }

  /// 🔹 حذف الكاش
  @override
  Future<void> clearCache() async {
    final keys = prefs.sharedPreferences.getKeys();

    for (var key in keys) {
      if (key.startsWith("home_page_")) {
        await prefs.sharedPreferences.remove(key);
      }
    }
  }
}
