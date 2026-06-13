import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hive_flutter/hive_flutter.dart';

class CloudSyncWidget extends StatelessWidget {
  const CloudSyncWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('sync_queue').listenable(),
      builder: (context, Box box, widget) {
        if (box.isEmpty) return const SizedBox.shrink();

        return Tooltip(
          message: "جاري مزامنة ${box.length} من البيانات...",
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // أيقونة السحابة مع أنيميشن بسيط (فتل خفيف أو نبض)
                TweenAnimationBuilder(
                  tween: Tween<double>(begin: 0, end: 1),
                  duration: const Duration(seconds: 1),
                  onEnd: () => {}, // فيك تخليه يعيد نفسه
                  builder: (context, double value, child) {
                    return Opacity(
                      opacity: 0.5 + (value * 0.5), // تأثير النبض
                      child: const Icon(
                        Icons.cloud_upload_rounded,
                        color: Colors.blueAccent,
                        size: 28,
                      ),
                    );
                  },
                ),
                // رقم المهام المنتظرة
                Positioned(
                  right: 0,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      '${box.length}',
                      style: const TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ).animate().fade(duration: 1000.ms),
          ),
        );
      },
    );
  }
}
