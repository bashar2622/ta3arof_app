import 'dart:ui';

import 'package:flutter/material.dart';
//import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gal/gal.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:ta3arof/core/utils/function/share_profile.dart';
import 'package:ta3arof/core/utils/function/spin.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:rxdart/rxdart.dart';
import 'package:screenshot/screenshot.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/device_services.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/responsive/device_type.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/data/models/user_all_details_model.dart';
import 'package:ta3arof/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:ta3arof/features/profile/presentation/widgets/arrow_spin.dart';
import 'package:ta3arof/features/profile/presentation/widgets/items.dart';
import 'package:ta3arof/features/profile/presentation/widgets/me.dart';
import 'package:ta3arof/features/profile/presentation/widgets/my_interests.dart';
import 'package:ta3arof/features/profile/presentation/widgets/options.dart';
import 'package:ta3arof/features/profile/presentation/widgets/shimmer/interests_shimmer.dart';
import 'package:ta3arof/features/profile/presentation/widgets/shimmer/me_shimmer.dart';
import 'package:ta3arof/features/streak_system/presentation/widget/streak_widget.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_app_empty_state.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';
import 'package:ta3arof/features/streak_system/presentation/widget/daily_spinner.dart';
import 'package:ta3arof/shared/widgets/get_premium.dart';
import 'package:ta3arof/shared/widgets/shared/shared_profile_card.dart';
import 'package:social_sharing_plus/social_sharing_plus.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    //  double completion = 0.7;
    return BlocProvider(
      create: (context) => sl<ProfileBloc>()..add(FetchProfileEvent()),
      child: ProfileBody(),
    );
  }
}

class ProfileBody extends StatefulWidget {
  const ProfileBody({super.key});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: ResponsiveScreen(
        padding: 0,
        builder: (context, deviceInfo) {
          final screenWidth = deviceInfo.screenWidth;
          final int chunk = deviceInfo.deviceType == DeviceType.mobile ? 2 : 3;
          return SizedBox(
            height: deviceInfo.screenHeight,
            width: screenWidth,
            child: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                // 1. حالة الخطأ (تبقى كما هي)
                if (state.errorMessage != null) {
                  return AppEmptyState(
                    title: state.errorMessage!,
                    message: '',
                    icon: Icons.dns_rounded,
                    iconColor: Colors.orange,
                    buttonText: "إعادة المحاولة",
                    onAction: () =>
                        context.read<ProfileBloc>().add(FetchProfileEvent()),
                  );
                }

                // 2. دمج حالة الـ Loading وحالة الـ Success مع الـ Skeletonizer
                final isLoading = state.fetchStatus == ProfileStatus.loading;

                if (state.fetchStatus == ProfileStatus.success || isLoading) {
                  return Skeletonizer(
                    effect: ShimmerEffect(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      duration: Duration(seconds: 1),
                    ),
                    enabled: isLoading, // يتم تفعيل التوهج فقط أثناء التحميل
                    child: Body(
                      theme: theme,
                      screenWidth: screenWidth,
                      chunk: chunk,
                      // إذا كان يحمل، نمرر كائن بروفايل وهمي مليء بنصوص مؤقتة ليرسم الـ Shimmer عليها
                      data: isLoading
                          ? UserAllDetailsModel.empty()
                          : state.profile,
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }
}

class Body extends StatefulWidget {
  const Body({
    super.key,
    required this.theme,
    required this.screenWidth,
    required this.chunk,
    required this.data,
  });

  final ThemeData theme;
  final double screenWidth;
  final UserAllDetailsModel data;
  final int chunk;

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  bool isTipOpen = false; // هل اللسان مفتوح أم يظهر السهم فقط؟
  bool showSpinner =
      false; // هل العجلة مفتوحة الآن؟  // للتحكم في ظهور الـ Overlay
  bool isSpinning = false;
  // لمنع الضغط المتكرر أثناء الدوران
  final prizes = [5, 10, 20, 50, 100, 0];
  // قيم الجوائز
  // 1. تعريف الـ Controller في بداية الكلاس
  final BehaviorSubject<int> selected = BehaviorSubject<int>();

  @override
  void dispose() {
    selected.close(); // إغلاق السابجكت
    super.dispose();
  }

  // 2. الميثود التي يتم استدعاؤها عند توقف العجلة
  void _handleWin(int value) {
    setState(() {
      isSpinning = false; // إعادة تفعيل الزر
    });

    // إظهار تنبيه بالنتيجة
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("مبروك! 🎉", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("لقد حصلت على مكافأة:"),
            const SizedBox(height: 10),
            Text(
              "$value نقطة",
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(
                  () => showSpinner = false,
                ); // إغلاق العجلة بعد استلام الجائزة
              },
              child: const Text("إضافة لرصيدي"),
            ),
          ),
        ],
      ),
    );

    // هنا يمكنك استدعاء الـ Bloc أو الـ API لتحديث النقاط في السيرفر (Laravel)
    // context.read<ProfileBloc>().add(AddPointsEvent(value));
  }

  @override
  Widget build(BuildContext context) {
    final appLocale = context.appLocale;
    final theme = Theme.of(context);
    final appScale = context.appScale;
    return Scaffold(
      // appBar: AppBar(
      //   leadingWidth: double.infinity,

      //   leading: Padding(
      //     padding: const EdgeInsets.all(16.0),
      //     child: GestureDetector(
      //       onTap: () => ShareProfile(),
      //       child: Align(
      //         alignment: Alignment.topLeft,
      //         child: Icon(FontAwesomeIcons.shareNodes),
      //       ),
      //     ),
      //   ),
      // ),
      body: ResponsiveScreen(
        builder: (context, deviceInfo) => Stack(
          children: [
            RefreshIndicator(
              onRefresh: () async {
                context.read<ProfileBloc>().add(FetchProfileEvent());
              },
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Me(
                      data: widget.data,
                      theme: widget.theme,
                      screenWidth: widget.screenWidth,
                    ),
                    MyInterests(
                      interests: widget.data.interests,
                      theme: widget.theme,
                      screenWidth: widget.screenWidth,
                    ),
                    // GetPremium(
                    //   screenWidth: deviceInfo.screenWidth,
                    //   theme: theme,
                    // ),
                    DynamicStreakWidget(),
                    // GetPremium(screenWidth: double.infinity, theme: theme),
                    Items(chunk: widget.chunk),
                    buildOptions(context),
                  ],
                ),
              ),
            ),
            ArrowSpin(
              onClick: () {
                setState(() => isTipOpen = !isTipOpen);
              },
              spinClick: () {
                setState(() {
                  showSpinner = true; // فتح العجلة
                  isTipOpen = false; // إغلاق اللسان
                });
              },
              isTipOpen: isTipOpen,
            ),
            // 2. العجلة عندما يتم تفعيلها (The Spinner Overlay)
            if (showSpinner)
              DailySpinner(
                onClose: () {
                  setState(() => showSpinner = false);
                },
              ),
          ],
        ),
      ),
    );
  }
}

Widget buildOptions(BuildContext context) {
  return Column(
    children: [
      buildOption(
        () {
          context.push(AppScreensKeys.updateProfile);
          // AppAlerts.showSuccessDialog(context);
        },
        context,
        Symbols.edit,
        "تعديل الملف الشخصي",
        isExit: false,
      ),
      buildOption(
        () {
          context.push(AppScreensKeys.helpSupportScreen);
        },
        context,
        Icons.shield_outlined,
        "مركز المساعدة والدعم",
      ),
      buildOption(
        () {
          context.push(AppScreensKeys.setting);
        },
        context,
        Symbols.settings,
        "إعدادات الحساب",
        isExit: false,
      ),
    ],
  );
}

Widget buildProfileSkeleton(double screenWidth, BuildContext context) {
  return SingleChildScrollView(
    child: Column(
      children: [
        buildMeShimmer(screenWidth), // اللي عملناه قبل شوي
        const SizedBox(height: 25),
        buildInterestsShimmer(screenWidth), // اللي عملناه قبل شوي
        const SizedBox(height: 25),
        // العناصر الثابتة منخليها بدون شيمر بس منعملها Fade بسيط
        Opacity(
          opacity: 0.5,
          child: Column(
            children: [const Items(chunk: 2), buildOptions(context)],
          ),
        ),
      ],
    ),
  );
}

Widget buildSocialIcon({
  required IconData icon,
  required Color color,
  required String label,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: InkWell(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );
}
