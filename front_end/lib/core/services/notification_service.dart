import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/features/guard_bloc/auth_bloc.dart';
import 'package:ta3arof/features/store/presentation/state_managment/store_bloc.dart';

class NotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifs =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    // 1. طلب الأذونات
    await _fcm.requestPermission(alert: true, badge: true, sound: true);

    // 2. إعداد إشعارات الأندرويد المحلية
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@drawable/ic_stat_ic_notification');
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );
    await _localNotifs.initialize(settings: settings);

    // 3. الاستماع للإشعارات والتطبيق في المقدمة
    // 3. الاستماع للإشعارات والتطبيق في المقدمة
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      Logger().i('new notification recieve ');
      var box = Hive.box('notification');
      int currentCount = box.get('unread_notif_count', defaultValue: 0);
      box.put('unread_notif_count', currentCount + 1);
      if (message.data['type'] == 'purchase_accepted') {
        sl<StoreBloc>().add(ChangeCoinsCounter());
        // إظهار إشعار محلي للمستخدم ليبشره بالرصيد الجديد
        _showLocalNotification(message);
        return;
      }
      // فحص نوع البيانات المرسلة من السيرفر
      if (message.data['type'] == 'plan_updated') {
        // 1. لا تستدعي _showLocalNotification (بذلك لن يظهر شيء للمستخدم)

        // 2. هنا نقوم بتحديث الـ Bloc أو الكاش
        // مثال:
        sl<AuthBloc>().add(AuthEvent.updatePlan(newPlan: message.data['plan']));

        print("تم تحديث الخطة صامتاً: ${message.data['plan']}");
        return; // توقف هنا ولا تكمل لإظهار الإشعار
      }

      // إذا لم يكن تحديث خطة، أظهر الإشعار العادي (مثل الإعجابات أو الزيارات)
      _showLocalNotification(message);
    });
  }

  static Future<void> _showLocalNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          importance: Importance.max,
          priority: Priority.high,
        );
    await _localNotifs.show(
      id: message.hashCode,
      title: message.notification?.title,
      body: message.notification?.body,
      notificationDetails: const NotificationDetails(android: androidDetails),
    );
  }
}
