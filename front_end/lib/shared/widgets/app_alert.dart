import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:ta3arof/core/services/sounde_service.dart';
import 'package:ta3arof/features/store/presentation/widget/store_popup.dart';
import 'package:ta3arof/shared/widgets/confetti.dart';

class AppAlerts {
  static OverlayEntry? _currentOverlay;

  static void showToast(BuildContext context, String message) {
    // إذا كان في تنبيه شغال، بنشيله عشان ما يطلعوا فوق بعض
    _currentOverlay?.remove();

    _currentOverlay = OverlayEntry(
      builder: (context) => Positioned(
        bottom:
            MediaQuery.of(context).size.height *
            0.12, // يظهر فوق الـ BottomNavBar شوي
        left: 25,
        right: 25,
        child: Material(
          color: Colors.transparent,
          child: Container(
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(
                  0xFF515151,
                ).withValues(alpha: 0.95), // نفس رمادي Zangi
                borderRadius: BorderRadius.circular(
                  4,
                ), // حواف شبه حادة متل الصورة
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontFamily: 'Cairo', // أو الخط اللي عم تستخدمه
                ),
              ),
            ),
          ),
        ),
      ),
    );

    // إدخال التنبيه في الشاشة
    Overlay.of(context).insert(_currentOverlay!);

    // إزالته تلقائياً بعد 3 ثوانٍ
    Future.delayed(const Duration(seconds: 3), () {
      _currentOverlay?.remove();
      _currentOverlay = null;
    });
  }

  static OverlayEntry? _connectivityOverlay;
  static void showConnectivityBar(BuildContext context, bool isOnline) {
    // إذا كان التنبيه موجوداً، نقوم بإزالته أولاً
    _connectivityOverlay?.remove();

    _connectivityOverlay = OverlayEntry(
      builder: (context) => Positioned(
        bottom:
            MediaQuery.of(context).padding.bottom +
            kToolbarHeight, // تحت الـ AppBar بالظبط
        left: 0,
        right: 0,
        child: Material(
          color: Colors.transparent,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(vertical: 4),
            color: isOnline ? Colors.green : Colors.red,
            child: Center(
              child: Text(
                isOnline ? "تم استعادة الاتصال" : "لا يوجد اتصال بالإنترنت",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ).animate().fadeIn(duration: 600.ms),
    );

    Overlay.of(context).insert(_connectivityOverlay!);

    // إذا رجع النت، نخفي الشريط بعد ثانيتين
    if (isOnline) {
      Future.delayed(const Duration(seconds: 2), () {
        _connectivityOverlay?.remove();
        _connectivityOverlay = null;
      });
    }
  }

  static void showMyToast(BuildContext context, String message, bool isError) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            Colors.transparent, // منخلي الخلفية شفافة لنرسم براحتنا
        elevation: 0,
        content: Container(
          padding: const EdgeInsets.all(16),
          // height: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isError ? Colors.redAccent : const Color(0xFF2E2E2E),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isError ? Icons.error_outline : Icons.done_all,
                color: Colors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void showSuccessDialog(BuildContext context) async {
    final controller = ConfettiController(duration: const Duration(seconds: 2));

    controller.play();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      SoundService().playCelebration();
      //await _player.play(AssetSource('sounds/achievement2.mp3'));
      // await _player.resume();
    });

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent, // لجعل الخلفية تبدو أنيقة
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 1. طبقة الانفجار
            CustomConfetti(controller: controller), // 2. طبقة الشارة
            Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.white, blurRadius: 20),
                        ],
                      ),
                      child: Icon(
                        Icons.verified,
                        size: 100,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "مبروك! تم توثيق حسابك",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
                .animate()
                .fadeIn(duration: 600.ms)
                .scale(begin: const Offset(1.05, 1.05)),
          ],
        ),
      ),
    );
  }

  static void showNotifyOverlay(
    BuildContext context,
    String text, {
    VoidCallback? onTap,
  }) {
    final overlay2 = Overlay.of(context);
    late OverlayEntry notifyEntry;

    notifyEntry = OverlayEntry(
      builder: (context) => NotifyOverlay(entry: notifyEntry, text: text),
    );

    overlay2.insert(notifyEntry);

    // إخفاء تلقائي بعد 5 ثوانٍ
    Future.delayed(const Duration(seconds: 5), () {
      if (notifyEntry.mounted) notifyEntry.remove();
    });
  }

  static void showEmptyWalletOverlay(BuildContext context) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) => NotifyOverlay(
        entry: entry,
        text: "رصيدك منخفض! اشحن محفظتك الآن للاستمتاع بالمميزات.",
      ),
    );

    overlay.insert(entry);

    // إخفاء تلقائي بعد 5 ثوانٍ
    Future.delayed(const Duration(seconds: 5), () {
      if (entry.mounted) entry.remove();
    });
  }

  static void showBoostAnimation(BuildContext context, String name) {
    final overlayAnimation = Overlay.of(context);
    late OverlayEntry entry4;

    entry4 = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: Material(
          color: Colors.black.withValues(alpha: 0.6),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  child: Lottie.asset(
                    'assets/lottie/Rocket_Launch.json',
                    repeat: false,
                    onLoaded: (composition) {
                      Future.delayed(const Duration(seconds: 3), () {
                        entry4.remove();
                      });
                    },
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'حسابك حصل على $name',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlayAnimation.insert(entry4);

    // // إخفاء تلقائي بعد 5 ثوانٍ
    // Future.delayed(const Duration(seconds: 5), () {
    //   if (entry.mounted) entry.remove();
    // });
  }
}
