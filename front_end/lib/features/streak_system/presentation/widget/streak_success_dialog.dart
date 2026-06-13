import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:ta3arof/data/models/streak_model.dart';

class StreakSuccessDialog extends StatelessWidget {
  final StreakModel streak;

  const StreakSuccessDialog({super.key, required this.streak});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // الـ Container الأبيض الأساسي
          Container(
            margin: const EdgeInsets.only(top: 45),
            padding: const EdgeInsets.fromLTRB(20, 70, 20, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "اليوم ${streak.currentDay} بنجاح!",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  streak.dailyMessage ??
                      "استمر في التقدم، أنت تبلي بلاءً حسناً!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                ),
                const SizedBox(height: 24),

                // زر الإغلاق الملون
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      "استمرار",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 🔥 هنا نضع الـ Lottie Animation فوق الكارد
          Positioned(
            top: 0,
            child: Lottie.asset(
              'assets/lottie/Trophy.json', // مسار ملفك
              width: 150,
              height: 150,
              repeat: false, // تشغيله مرة واحدة فقط
            ),
          ),
        ],
      ),
    );
  }
}
