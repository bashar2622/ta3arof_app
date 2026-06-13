import 'dart:convert';

import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'package:ta3arof/features/notifiication/data/model/notification_model.dart';

abstract class NotificationLocalDataSource {
  Future<void> cacheNotifications(int page, List<NotificationModel> data);
  Future<List<NotificationModel>> getCachedNotifications(int page);
  Future<void> clearCache();
}

class NotificationLocalDataSourceImpl implements NotificationLocalDataSource {
  final SharedPreferenceStorage prefs;

  NotificationLocalDataSourceImpl(this.prefs);

  String _key(int page) => "notifications_page_$page";

  @override
  Future<void> cacheNotifications(
    int page,
    List<NotificationModel> data,
  ) async {
    final jsonList = data.map((e) => e.toJson()).toList();

    await prefs.sharedPreferences.setString(_key(page), jsonEncode(jsonList));
  }

  @override
  Future<List<NotificationModel>> getCachedNotifications(int page) async {
    final jsonString = prefs.sharedPreferences.getString(_key(page));

    if (jsonString == null) return [];

    final List decoded = jsonDecode(jsonString);

    return decoded.map((e) => NotificationModel.fromJson(e)).toList();
  }

  @override
  Future<void> clearCache() async {
    final keys = prefs.sharedPreferences.getKeys();

    for (var key in keys) {
      if (key.startsWith("notifications_page_")) {
        await prefs.sharedPreferences.remove(key);
      }
    }
  }
}
