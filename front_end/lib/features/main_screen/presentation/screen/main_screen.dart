import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';
import 'package:ta3arof/core/services/socket_service.dart';
import 'package:ta3arof/core/services/sounde_service.dart';
import 'package:ta3arof/features/add_freind/presentation/bloc/usersearch_bloc.dart';
import 'package:ta3arof/features/ai_assestant/presentation/screens/ai_assestant.dart';
import 'package:ta3arof/features/chat/presentation/screen/empty_chat_screen.dart';
import 'package:ta3arof/features/home/presentation/screen/home.dart';
import 'package:ta3arof/features/network/network_cubit.dart';
import 'package:ta3arof/features/offers/data/model/offers_model.dart';
import 'package:ta3arof/features/offers/presentation/state_managment/offers_bloc.dart';
import 'package:ta3arof/features/offers/presentation/widget/offers_widget.dart';
import 'package:ta3arof/features/profile/presentation/screen/profile.dart';
import 'package:ta3arof/features/store/presentation/screen/store.dart';
import 'package:ta3arof/features/streak_system/presentation/bloc/streak_bloc.dart';
import 'package:ta3arof/features/user_daily_task_notify/user_daily_task_notify_bloc.dart';
import 'package:ta3arof/features/user_state_bloc/userstate_bloc.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/streak_popup.dart';

class _NavItem {
  final IconData icon;
  final String label;

  _NavItem({required this.icon, required this.label});
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with WidgetsBindingObserver {
  //final Map<int, Widget> _cachedScreens = {};

  // Widget _buildScreen(int index) {
  //   if (_cachedScreens.containsKey(index)) {
  //     return _cachedScreens[index]!;
  //   }

  //   late Widget screen;

  //   switch (index) {
  //     case 0:
  //       screen = const HomeScreen();
  //       break;
  //     case 1:
  //       screen = const EmptyChatScreen();
  //       break;
  //     case 2:
  //       screen = const AiAssestant();
  //       break;
  //     case 3:
  //       screen = const Profile();
  //       break;
  //   }

  //   _cachedScreens[index] = screen;
  //   return screen;
  // }

  int selectedIndex = 0;
  final List<bool> _activatedTabs = [
    true,
    false,
    false,
    false,
    false,
  ]; // الأول مفعل تلقائياً
  //late ConfettiController _confettiController;
  StreamSubscription? _syncSubscription;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    context.read<StreakBloc>().add(CheckStreakEvent());
    context.read<UserstateBloc>().add(GetuserData());
    _initOnlineStatus();
    _syncSubscription = sl<SyncService>().syncStatusStream.listen((event) {
      if (event['status'] == 'error') {
        AppAlerts.showToast(context, event['message']);
      } else if (event['status'] == 'success') {
        AppAlerts.showToast(context, event['message']);
      }
    });
  }

  void _initOnlineStatus() {
    sl<LaravelEchoService>().connect();
  }

  @override
  void dispose() {
    _syncSubscription!.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      sl<LaravelEchoService>().disconnect();
    } else if (state == AppLifecycleState.resumed) {
      sl<LaravelEchoService>().connect();
    }
  }

  final List<Widget> screens = [
    const EmptyChatScreen(),
    const HomeScreen(),
    const AiAssestant(),
    const Profile(),
    const Store(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    final appLocale = context.appLocale;

    final items = [
      _NavItem(icon: Icons.chat_bubble_rounded, label: appLocale.chats),
      _NavItem(icon: FontAwesomeIcons.peopleGroup, label: appLocale.home),
      _NavItem(
        icon: Icons.auto_awesome_outlined,
        label: appLocale.helper,
      ), // غيرنا الأيقونة لـ Helper الذكي
      _NavItem(icon: Icons.person_rounded, label: appLocale.profile),
      _NavItem(icon: FontAwesomeIcons.coins, label: 'متجر'),
    ];
    ConnectivityStatus? lastStatus;

    return BlocListener<NetworkCubit, ConnectivityStatus>(
      listener: (context, status) {
        Logger().i('network status changes');
        if (status == ConnectivityStatus.disconnected &&
            lastStatus != ConnectivityStatus.disconnected) {
          AppAlerts.showToast(context, '❌ لا يوجد اتصال بالانترنت');
        }

        if (status == ConnectivityStatus.connected &&
            lastStatus == ConnectivityStatus.disconnected) {
          AppAlerts.showToast(context, '✅ تم استعادة الاتصال');
        }
        lastStatus = status;
      },

      child: MultiBlocListener(
        listeners: [
          BlocListener<StreakBloc, StreakState>(
            // أداء أفضل: لا تجعل المستمع يعمل إلا إذا تغيرت الحالة فعلياً
            listenWhen: (previous, current) =>
                previous.status != current.status,
            listener: (context, state) {
              // 1. فحص الأمان: لا تظهر أي شيء إذا لم تكن الحالة "success"
              if (state.status == StreakStatus.success &&
                  state.streakModel != null) {
                final streak = state.streakModel!;

                // 2. التحقق من اكتمال التحدي الكلي
                if (streak.isCompleted) {
                  SoundService().playCelebration();
                  // _showGrandPrizeDialog(context);
                }

                // 3. منطق إظهار الـ Overlay (البانر العلوي)
                // نظهره فقط إذا كان الـ Bloc يقول أنه يجب إظهاره (shouldShow)
                if (state.shouldShow) {
                  final overlay = Overlay.of(context);
                  late OverlayEntry entry;

                  entry = OverlayEntry(
                    builder: (context) {
                      return StreakTopBanner(
                        state: state,
                        streak: streak.currentDay, // نمرر القيمة بأمان الآن
                        onClose: () {
                          if (entry.mounted) entry.remove();
                        },
                      );
                    },
                  );

                  overlay.insert(entry);

                  // إغلاق تلقائي بعد 5 ثوانٍ (10 ثوانٍ كثيرة جداً على بانر علوي)
                  Future.delayed(const Duration(seconds: 5), () {
                    if (entry.mounted) entry.remove();
                  });
                }
              }

              // 4. معالجة حالة الفشل (اختياري)
              if (state.status == StreakStatus.failure) {
                // يمكنك إظهار Snackbar هنا إذا أردت
              }
            },
          ),
          BlocListener<UserDailyTaskNotifyBloc, UserDailyTaskNotifyState>(
            listener: (context, state) {
              Logger().i('daily bloc task initial ..................');
              if (state.userDailyNotifyStatus ==
                  UserDailyNotifyStatus.available) {
                AppAlerts.showNotifyOverlay(
                  context,
                  'مهامك اليومية جاهزة , أنجزها لتحصل على المكافأت',
                  onTap: () {
                    // هنا نضع كود التنقل
                    context.push(AppScreensKeys.notifications);
                    // أو أي مسار تستخدمه لشاشة الإشعارات
                  },
                );
              }
            },
          ),
          BlocListener<OffersBloc, OffersState>(
            listenWhen: (previous, current) =>
                previous.offersStatus != current.offersStatus,
            listener: (context, state) {
              Logger().i('daily offers  sucess ..................');
              if (state.offersStatus == OffersStatus.success &&
                  state.offer!.offers.isNotEmpty) {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) => OfferOverlay(
                    offers: state.offer!.offers,
                    walletKey: GlobalKey(),
                  ),
                );
              }
            },
          ),
        ],
        child: BlocProvider(
          create: (context) => sl<UserSearchBloc>(),
          child: Scaffold(
            body: IndexedStack(
              index: selectedIndex,
              children: [
                _buildLazyScreen(0, const EmptyChatScreen()),
                _buildLazyScreen(1, const HomeScreen()),
                _buildLazyScreen(2, const AiAssestant()),
                _buildLazyScreen(3, const Profile()),
                _buildLazyScreen(4, const Store()),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: selectedIndex,
              onTap: (index) => setState(() {
                _activatedTabs[index] =
                    true; // تفعيل التبويب عند الضغط عليه لأول مرة
                selectedIndex = index;
              }),
              backgroundColor: theme.bottomNavigationBarTheme.backgroundColor,
              selectedItemColor:
                  theme.bottomNavigationBarTheme.selectedItemColor,
              unselectedItemColor:
                  theme.bottomNavigationBarTheme.unselectedItemColor,
              showUnselectedLabels: true, // يفضل إظهارها لسهولة الاستخدام
              items: items
                  .map(
                    (e) => BottomNavigationBarItem(
                      icon: Icon(e.icon),
                      label: e.label,
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLazyScreen(int index, Widget screen) {
    return _activatedTabs[index]
        ? screen
        : const SizedBox.shrink(); // مكان فارغ حتى يضغط المستخدم على التبويب
  }
}
