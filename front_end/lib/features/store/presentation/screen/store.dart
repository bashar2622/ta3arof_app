import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/sounde_service.dart';
import 'package:ta3arof/core/utils/function/store_dilaog.dart';
import 'package:ta3arof/core/utils/responsive/responsive_screen.dart';
import 'package:ta3arof/features/offers/presentation/state_managment/offers_bloc.dart';
import 'package:ta3arof/features/offers/presentation/widget/offers_widget.dart';
import 'package:ta3arof/features/store/data/model/purchase_model.dart';
import 'package:ta3arof/features/store/data/model/store_response.dart';
import 'package:ta3arof/features/store/presentation/state_managment/store_bloc.dart';
import 'package:ta3arof/features/store/presentation/widget/prizes_section.dart';
import 'package:ta3arof/shared/widgets/app_alert.dart';
import 'package:ta3arof/shared/widgets/custom_app_empty_state.dart';
import 'package:ta3arof/shared/widgets/custom_loading.dart';
// تأكد من استيراد كلاس الألوان الخاص بك
// import 'package:ta3arof/core/theme/colors_palette.dart';
import 'package:slide_countdown/slide_countdown.dart'; // تأكد من الاستيراد

class Store extends StatefulWidget {
  const Store({super.key});

  @override
  State<Store> createState() => _StoreState();
}

class _StoreState extends State<Store> {
  final GlobalKey walletKey = GlobalKey();

  late bool showEmptyWallet;
  @override
  void initState() {
    super.initState();
    setState(() {
      showEmptyWallet = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StoreBloc, StoreState>(
      listenWhen: (previous, current) =>
          previous.isLoading != current.isLoading ||
          previous.purchaseStatus != current.purchaseStatus ||
          previous.exchangeStatus != current.exchangeStatus ||
          previous.status != current.status,
      listener: (context, state) {
        // 1. إدارة الـ Loading Dialog
        // من الأفضل استخدام Try/Catch للتأكد من أن الـ Dialog يغلق دائماً
        if (state.isLoading) {
          LoadingDialog.show(context);
        } else {
          LoadingDialog.hide(context);
        }
        Logger().i(state.exchangeStatus);
        // 2. معالجة نجاح عملية الشراء (Purchase)
        if (state.purchaseStatus == PurchaseStatus.success) {
          AppAlerts.showNotifyOverlay(
            context,
            state.purchaseResponse?.meesage ??
                "تم تسجيل العملية، سيتم إضافة الرصيد بعد المراجعة",
          );
          // اختياري: إغلاق الـ Payment Dialog بعد النجاح
          return;
        }

        // 3. معالجة فشل عملية الشراء
        if (state.purchaseStatus == PurchaseStatus.failure) {
          AppAlerts.showMyToast(
            context,
            state.errorMessage ?? 'حدث خطأ ما',
            true,
          );
          return;
        }
        if (state.exchangeStatus == ExchangeStatus.failure) {
          SoundService().playError();
          HapticFeedback.heavyImpact();
          AppAlerts.showMyToast(
            context,
            state.errorMessage ?? 'حدث خطأ ما',
            true,
          );
          return;
        }

        // 4. معالجة نجاح عملية تحويل النقاط (Exchange)
        if (state.exchangeStatus == ExchangeStatus.success) {
          Logger().i(state.prize!.type);
          if (state.prize!.type == 'boost') {
            AppAlerts.showBoostAnimation(context, state.prize!.name);
            return;
          }
          final message =
              state.purchaseResponse ??
              PurchaseModel(success: true, meesage: "تم تحويل النقاط بنجاح");
          // تحديث البيانات فوراً ليرى المستخدم رصيده الجديد
          context.read<StoreBloc>().add(GetStoreDataEvent());
          AppAlerts.showMyToast(context, message.meesage, false);
          return;
        }

        // 5. إشعار المحفظة الفارغة (Wallet Warning)
        // يظهر فقط عند نجاح جلب بيانات المتجر لأول مرة والرصيد صفر
        if (state.status == StoreStatus.success &&
            showEmptyWallet == true &&
            (state.storeData?.wallet?.coins ?? 0) < 10) {
          AppAlerts.showEmptyWalletOverlay(context);
          setState(() {
            showEmptyWallet = false;
          });
          return;
        }
      },
      builder: (context, state) {
        if (state.status == StoreStatus.loading) {
          return Center(child: CircularProgressIndicator());
        }

        if (state.status == StoreStatus.failure) {
          return AppEmptyState(
            title: "لا يوجد اتصال",
            message: state.errorMessage ?? "حاول لاحقاً",
            icon: Icons.wifi_off,
            iconColor: Colors.blueGrey,
            buttonText: "إعادة المحاولة",
            onAction: () {
              context.read<StoreBloc>().add(GetStoreDataEvent());
            },
          );
        }
        if (state.status == StoreStatus.success) {
          return ResponsiveScreen(
            builder: (context, deviceInfo) {
              final width = deviceInfo.screenWidth;
              final data = state.storeData;
              return Scaffold(
                backgroundColor: ColorsPalette.backgroundColor,
                appBar: AppBar(
                  //backgroundColor: ColorsPalette.primaryColor,
                  elevation: 0,
                  systemOverlayStyle: SystemUiOverlayStyle(
                    statusBarColor: ColorsPalette.primaryColor,
                    systemNavigationBarColor: ColorsPalette.primaryColor,
                    systemNavigationBarDividerColor: ColorsPalette.primaryColor,
                  ),
                  title: Text(
                    "متجر تعارف الملكي",
                    style: TextStyle(
                      color: ColorsPalette.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                ),
                body: RefreshIndicator(
                  onRefresh: () async {
                    context.read<StoreBloc>().add(GetStoreDataEvent());
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // 1. قسم المحفظة (The Wallet)
                        _buildRoyalWallet(width, data!.wallet!, walletKey),
                        CoinsSection(
                          width: width,
                          coinPlans: state.storeData!.coinsPlans,
                        ),
                        PointSection(
                          pointPlans: state.storeData!.pointPlans,
                          width: width,
                        ),
                        PrizesSection(prizes: state.storeData!.prizes),
                        const SizedBox(height: 10),
                        BlocBuilder<OffersBloc, OffersState>(
                          builder: (context, state) {
                            if (state.offersStatus == OffersStatus.success) {
                              return OfferOverlay(
                                walletKey: walletKey,
                                offers: state.offer!.offers,
                                showTitle: false,
                              );
                            }
                            return SizedBox.shrink();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
        return SizedBox();
      },
    );
  }

  // ويدجت المحفظة الملكية
  Widget _buildRoyalWallet(double width, Wallet data, GlobalKey walletKey) {
    return Container(
      width: width,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorsPalette.primaryColor,
        gradient: LinearGradient(
          colors: [
            ColorsPalette.primaryColor.withValues(alpha: 0.7),
            ColorsPalette.primaryColor.withValues(alpha: 0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: ColorsPalette.primaryColor.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            children: [
              const Text(
                "محفظتي",
                style: TextStyle(
                  color: ColorsPalette.dividerColor,
                  fontSize: 18,
                ),
              ),
              Image(
                    image: AssetImage('${AppConstantce.images}coin.png'),
                    width: 100,
                    height: 100,
                    key: walletKey,
                  )
                  .animate(
                    onPlay: (controller) => controller.repeat(),
                  ) // تكرار اللمعة بشكل مستمر
                  .shimmer(
                    delay: Duration(seconds: 5),
                    duration: Duration(seconds: 2),
                    color: Colors.white.withValues(alpha: 0.5),
                    colors: [
                      Colors.white.withValues(alpha: 0.0),
                      Colors.white.withValues(alpha: 0.6),
                      Colors.white.withValues(alpha: 0.0),
                    ],
                    stops: const [0.1, 0.5, 0.9],
                  ),
            ],
          ),
          SizedBox(width: 10),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // في صفحة المتجر (Store Screen)
                BlocBuilder<StoreBloc, StoreState>(
                  buildWhen: (previous, current) =>
                      previous.storeData?.wallet?.coins !=
                      current.storeData?.wallet?.coins,
                  builder: (context, state) {
                    final coins = state.storeData?.wallet?.coins ?? 0;

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // هذا الويدجت يجعل تغيير الرقم يبدو كأنميشن احترافي
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          transitionBuilder:
                              (Widget child, Animation<double> animation) {
                                return ScaleTransition(
                                  scale: animation,
                                  child: child,
                                );
                              },
                          child: Text(
                            "$coins",
                            key: ValueKey<int>(
                              coins,
                            ), // مهم جداً ليعرف الأنميشن أن الرقم تغير
                            style: TextStyle(
                              color: ColorsPalette.accentColor,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        Text(
                          'عملة ذهبية',
                          style: TextStyle(
                            color: ColorsPalette.accentColor,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                Row(
                  children: [
                    Image(
                          image: AssetImage(
                            '${AppConstantce.images}points.png',
                          ),
                          width: 50,
                          height: 50,
                        )
                        .animate(
                          onPlay: (controller) => controller.repeat(),
                        ) // تكرار اللمعة بشكل مستمر
                        .shimmer(
                          delay: Duration(seconds: 10),
                          duration: Duration(seconds: 2),
                          color: Colors.white.withValues(alpha: 0.5),
                          colors: [
                            Colors.white.withValues(alpha: 0.0),
                            Colors.white.withValues(alpha: 0.6),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                          stops: const [0.1, 0.5, 0.9],
                        ),
                    SizedBox(width: 5),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${data.points}',
                            style: TextStyle(
                              color: ColorsPalette.accentColor,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: '\n'),
                          TextSpan(
                            text: 'نقاط',
                            style: TextStyle(
                              color: ColorsPalette.accentColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildBalanceInfo(
  IconData icon,
  Color color,
  String value,
  String label,
) {
  return Row(
    children: [
      Stack(
        alignment: Alignment.center,
        children: [
          Icon(icon, color: color, size: 35),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: ColorsPalette.successColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, size: 10, color: Colors.white),
            ),
          ),
        ],
      ),
      const SizedBox(width: 10),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: ColorsPalette.dividerColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
    ],
  );
}

class CoinsSection extends StatelessWidget {
  final List<CoinPlan> coinPlans;
  final double width;
  const CoinsSection({super.key, required this.width, required this.coinPlans});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Text(
            "1. شراء العملات",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ColorsPalette.primaryColor,
            ),
          ),
          const SizedBox(height: 15),
          // 2. قائمة باقات الشراء
          ...List.generate(coinPlans.length, (index) {
            return _buildPurchaseCard(
              width: width,
              subtitle: coinPlans[index].name,
              bonus: coinPlans[index].bonusCoins,
              bonusEndsAt: coinPlans[index].bonusEndsAt,
              title:
                  "${coinPlans[index].coinsAmount} 🪙 - ${coinPlans[index].price} \$",
              image: "assets/images/coins_stack.png", // استبدلها بصورك
              onTap: () {
                StoreDilaog.showPaymentMethods(context, coinPlans[index]);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPurchaseCard({
    required double width,
    required String title,
    String? subtitle,
    required String image,
    required VoidCallback onTap,
    int bonus = 0,
    DateTime? bonusEndsAt,
  }) {
    // حساب الوقت المتبقي
    final Duration? remainingTime = bonusEndsAt?.difference(DateTime.now());

    // التحقق من أن البونص ما زال صالحاً (الوقت لم ينتهِ بعد)
    bool hasValidBonus =
        bonus > 0 && remainingTime != null && !remainingTime.isNegative;

    return Stack(
      children: [
        Container(
          width: width,
          margin: const EdgeInsets.only(bottom: 12, top: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: ColorsPalette.primaryColor,
            gradient: LinearGradient(
              colors: [
                ColorsPalette.primaryColor.withValues(alpha: 0.7),
                ColorsPalette.primaryColor.withValues(alpha: 0.9),
              ],
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: hasValidBonus
                  ? Colors.amber
                  : ColorsPalette.dangerColor.withValues(alpha: 0.3),
              width: hasValidBonus ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              // صورة الكوينز
              Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('${AppConstantce.images}coins.png'),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              // النصوص والعداد
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subtitle != null)
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    // العداد التنازلي الحي
                    if (hasValidBonus)
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.timer,
                              color: ColorsPalette.accentColor,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Directionality(
                              textDirection: TextDirection.ltr,
                              child: SlideCountdown(
                                duration: remainingTime,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                separatorStyle: const TextStyle(
                                  color: Colors.amber,
                                  fontSize: 10,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                onDone: () {
                                  // يمكنك هنا استدعاء setState لتحديث الواجهة وإخفاء البونص فور انتهاء الوقت
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              // زر الشراء
              ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "شراء",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        // شارة البونص الذهبية
        if (hasValidBonus)
          Positioned(
            top: 0,
            right: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  const BoxShadow(color: Colors.black26, blurRadius: 4),
                ],
              ),
              child: Text(
                "+$bonus مجاني",
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class PointSection extends StatelessWidget {
  final List<PointPlan> pointPlans;
  final double width;
  const PointSection({
    super.key,
    required this.pointPlans,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const SizedBox(height: 20),
          const Text(
            "2.  استبدال العملات",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ColorsPalette.primaryColor,
            ),
          ),
          const SizedBox(height: 15),
          ...List.generate(pointPlans.length, (index) {
            return _buildPointExchangeCard(
              width: width,
              subtitle: pointPlans[index].name,
              bonus: pointPlans[index].bonusPoints,
              bonusEndsAt: pointPlans[index].bonusEndsAt,
              title:
                  "${pointPlans[index].pointsAmount} نقطة - ${pointPlans[index].coinsCost}  🪙",
              image: "assets/images/coins_stack.png", // استبدلها بصورك
              onTap: () {
                StoreDilaog.showConfirmationDialog(
                  context,
                  pointPlans[index].id,
                  pointPlans[index].pointsAmount.toString(),
                  pointPlans[index].coinsCost.toString(),
                  () {
                    context.read<StoreBloc>().add(
                      ExchangePointsEvent(id: pointPlans[index].id),
                    );
                  },
                );
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPointExchangeCard({
    required double width,
    required String title,
    String? subtitle,
    required String image,
    required VoidCallback onTap,
    int bonus = 0,
    DateTime? bonusEndsAt,
  }) {
    // حساب الوقت المتبقي
    final Duration? remainingTime = bonusEndsAt?.difference(DateTime.now());

    // التحقق من أن البونص ما زال صالحاً (الوقت لم ينتهِ بعد)
    bool hasValidBonus =
        bonus > 0 && remainingTime != null && !remainingTime.isNegative;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: width,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: ColorsPalette.primaryColor,
            gradient: LinearGradient(
              colors: [
                ColorsPalette.primaryColor.withValues(alpha: 0.7),
                ColorsPalette.primaryColor.withValues(alpha: 0.9),
              ],
            ),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: ColorsPalette.dangerColor.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // الصورة (مثل الصندوق أو الخزنة)
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage('${AppConstantce.images}points.png'),
                  ),
                ),
              ),
              const SizedBox(width: 15),

              // النصوص
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subtitle != null)
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: ColorsPalette.whaiteColor,
                          fontSize: 11,
                        ),
                      ),
                    FittedBox(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: ColorsPalette.whaiteColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (hasValidBonus)
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Row(
                          children: [
                            Icon(
                              Icons.timer,
                              color: ColorsPalette.accentColor,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Directionality(
                              textDirection: TextDirection.ltr,
                              child: SlideCountdown(
                                duration: remainingTime,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                separatorStyle: const TextStyle(
                                  color: Colors.amber,
                                  fontSize: 10,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                onDone: () {
                                  // يمكنك هنا استدعاء setState لتحديث الواجهة وإخفاء البونص فور انتهاء الوقت
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: onTap,

                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsPalette.whaiteColor,
                  side: const BorderSide(color: ColorsPalette.primaryTextColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  children: [
                    Text(
                      "استبدال",
                      style: TextStyle(
                        color: ColorsPalette.primaryTextColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 5),
                    Image(
                          image: AssetImage(
                            '${AppConstantce.images}points.png',
                          ),
                          width: 20,
                          height: 20,
                        )
                        .animate(
                          onPlay: (controller) => controller.repeat(),
                        ) // تكرار اللمعة بشكل مستمر
                        .shimmer(
                          delay: Duration(seconds: 10),
                          duration: Duration(seconds: 2),
                          color: Colors.white.withValues(alpha: 0.5),
                          colors: [
                            Colors.white.withValues(alpha: 0.0),
                            Colors.white.withValues(alpha: 0.6),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                          stops: const [0.1, 0.5, 0.9],
                        ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (hasValidBonus)
          Positioned(
            top: -5,
            right: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  const BoxShadow(color: Colors.black26, blurRadius: 4),
                ],
              ),
              child: Text(
                "+$bonus مجاني",
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
