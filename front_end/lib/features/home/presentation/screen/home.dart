import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/function/advanced_filter.dart';
import 'package:ta3arof/features/home/presentation/screen/bloc/home_bloc.dart';
import 'package:ta3arof/features/home/presentation/widgets/home_body.dart';
import 'package:ta3arof/features/home/presentation/widgets/home_filters.dart';
import 'package:hive/hive.dart';
import 'package:ta3arof/shared/widgets/reminds_trail.dart';
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   late PageController pageController; // PageController for controlling PageView

//   final filters = ["All", 'Nearby', 'Matches'];
//   int selectedIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     pageController = PageController(
//       initialPage: selectedIndex,
//); // Initialize PageController
// WidgetsBinding.instance.addPostFrameCallback((_) {
//   _maybeShowPremiumFirstTime();
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     builder: (_) => ProfileCompletionHub(completion: 0.45),
//   );
// });
// }

// Future<void> _maybeShowPremiumFirstTime() async {
//   if (await PremiumDialogManager.canShowDialog()) {
//     Functions.showPremiumFeatures(context);
//     PremiumDialogManager.markDialogShown();
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => sl<HomeBloc>()..add(HomeGetDataEvent()),
//       child: Scaffold(
//         appBar: AppBar(
//           leading: GestureDetector(
//             onTap: () {
//             },
//             child: Icon(Icons.tune),
//           ),
//           title: Text('ابحث عن شريك'),
//           centerTitle: true,
//           bottom: PreferredSize(
//             preferredSize: Size.fromHeight(60),
//             child: HomeFilters(
//               value: (index) {
//                 setState(() {
//                   selectedIndex = index;
//                 });
//               },
//               selectedIndex: selectedIndex,
//               pageController: pageController,
//               filters: filters,
//             ),
//           ),
//         ),
//         body: SafeArea(
//           child: HomeBody(
//             value: (value) {
//               setState(() {
//                 selectedIndex =
//                     value; // Update selectedIndex when PageView is swiped
//               });
//             },
//             pageController: pageController,
//             filters: filters,
//           ),
//         ),
//       ),
//     );
//   }
// }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeBloc>(),
      child: HomeHandle(),
    );
  }
}

class HomeHandle extends StatefulWidget {
  const HomeHandle({super.key});

  @override
  State<HomeHandle> createState() => _HomeHandleState();
}

class _HomeHandleState extends State<HomeHandle> {
  late PageController pageController;
  final filters = ["الكل", 'القريبون', 'المتوافقون']; // ترجمة الفلاتر للعربية
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: selectedIndex);
    context.read<HomeBloc>().add(HomeGetDataEvent());
    getDeviceToken(); // استدعاء الدالة عند فتح التطبيق
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Got a message whilst in the foreground!');
      if (message.notification != null) {
        print('Notification Title: ${message.notification!.title}');
        print('Notification Body: ${message.notification!.body}');

        // يمكنك هنا إظهار SnackBar أو Alert لتنبيه المستخدم
      }
    });
  }

  void getDeviceToken() async {
    String? token = await FirebaseMessaging.instance.getToken();

    print("---------------------------------------");
    print("FCM TOKEN: $token");
    print("---------------------------------------");

    // هنا يجب أن ترسل هذا التوكن لـ Laravel عبر API
    // سنقوم بهذه الخطوة بعد قليل
  }

  @override
  void dispose() {
    pageController.dispose(); // ضروري جداً لمنع تسريب الذاكرة (Memory Leak)
    super.dispose();
  }

  Future<int> getNotifCount(ApiConsumer api) async {
    final result = await api.get(EndPoint.getUnreadCount);
    Logger().i(result);
    return result['data']['unread_count'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          // CloudSyncWidget(),
          ValueListenableBuilder(
            valueListenable: Hive.box(
              'notification',
            ).listenable(keys: ['unread_notif_count']),
            builder: (context, box, widget) {
              int unreadCount = box.get('unread_notif_count', defaultValue: 0);

              return Badge(
                alignment: Alignment.centerRight,
                label: Text(
                  '$unreadCount',
                ).animate().slide(begin: Offset(-50, 0), end: Offset(0, 0)),
                // showBadge: unreadCount > 0, // يختفي الـ Badge إذا كان الصفر
                child: IconButton(
                  onPressed: () {
                    context.push(AppScreensKeys.notification);
                    // تصفير العداد محلياً عند الضغط لدخول صفحة الإشعارات
                    box.put('unread_notif_count', 0);
                  },
                  icon: const Icon(Icons.notifications_active_outlined),
                ),
              );
            },
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.tune),
          onPressed: () {
            showAdvancedFiltersBottomSheet(context);
            // هنا تضع دالة الفلتر المتقدمة
          },
        ),
        title: const Text('ابحث عن شريك'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: HomeFilters(
            value: (index) {
              if (mounted) {
                setState(() => selectedIndex = index);
              }
              // لجعل الصفحة تتحرك عند الضغط على الفلتر
              pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            selectedIndex: selectedIndex,
            pageController: pageController,
            filters: filters,
          ),
        ),
      ),
      // الـ body سيأخذ كامل المساحة المتبقية تلقائياً
      body: Column(
        children: [
          TrialTimerWidget(),
          Expanded(
            child: HomeBody(
              value: (value) {
                setState(() => selectedIndex = value);
              },
              pageController: pageController,
              filters: filters,
            ),
          ),
        ],
      ),
    );
  }
}
