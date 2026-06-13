import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/boostrap_app.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:ta3arof/core/utils/global_context.dart';
import 'firebase_options.dart';
import 'package:ta3arof/core/services/notification_service.dart'; // افترضت أنك تضع الخدمة هنا
import 'package:ta3arof/core/services/ad_mobile_service.dart';

// 1. معالج الخلفية: يجب أن يكون دالة مستقلة (Global Function)
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Logger().i("إشعار في الخلفية: ${message.messageId}");
}

void main() {
  runZonedGuarded(
    () async {
      final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
      FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

      await initDependency();

      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // 2. تسجيل معالج الخلفية فور بدء التطبيق
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      // 3. تهيئة خدمة الإشعارات الخاصة بك (التي تحتوي على طلب الإذن وتهيئة Local Notifications)
      await NotificationService.initialize();

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        Logger().i("تم فتح التطبيق من إشعار: ${message.data}");
        Logger().i(message.data);
        Logger().i('11111111111');
        //sl<GlobalContext>().currentContext!.push(AppScreensKeys.notifications);
      });
      RemoteMessage? initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (initialMessage != null) {
        Logger().i('22222222222222222222222');
        sl<GlobalContext>().currentContext!.push(AppScreensKeys.notifications);
      }
      AdMobileService.init();
      FlutterNativeSplash.remove();
      runApp(const BoostrapApp());
    },
    (error, stack) {
      // Logger().i("خطأ في بدء التطبيق: $error");
    },
  );
}

// import 'package:flutter/material.dart';

// // =========================================================================
// // 5. طبقة الـ UI بـ Flutter (تستقبل خدماتها جاهزة ومحقونة بالكامل من الخارج)
// // =========================================================================
// void main() {
//   // 3. تمرير الخدمة جاهزة للشاشة عبر الـ Constructor
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               ElevatedButton(
//                 onPressed: () {
//                   final obj1 = Without();
//                   final obj2 = Without();

//                   obj1.increment();
//                   obj2.increment();

//                   print("Without Singleton");
//                   print("obj1 counter = ${obj1.counter}");
//                   print("obj2 counter = ${obj2.counter}");
//                   print("obj1 hash = ${obj1.hashCode}");
//                   print("obj2 hash = ${obj2.hashCode}");
//                 },
//                 child: const Text('Without Singleton'),
//               ),

//               const SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: () {
//                   final obj1 = WithSingleton();
//                   final obj2 = WithSingleton();

//                   obj1.increment();
//                   obj2.increment();

//                   print("With Singleton");
//                   print("obj1 counter = ${obj1.counter}");
//                   print("obj2 counter = ${obj2.counter}");
//                   print("obj1 hash = ${obj1.hashCode}");
//                   print("obj2 hash = ${obj2.hashCode}");
//                 },
//                 child: const Text('With Singleton'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class Without {
//   int counter = 0;

//   void increment() {
//     counter++;
//   }
// }

// class WithSingleton {
//   static final WithSingleton _instance = WithSingleton._internal();

//   factory WithSingleton() {
//     return _instance;
//   }

//   WithSingleton._internal();

//   int counter = 0;

//   void increment() {
//     counter++;
//   }
// }
