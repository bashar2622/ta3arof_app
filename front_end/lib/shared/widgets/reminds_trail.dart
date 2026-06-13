import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/storage/shared_preference_storage.dart';

class TrialTimerWidget extends StatefulWidget {
  const TrialTimerWidget({super.key});

  @override
  _TrialTimerWidgetState createState() => _TrialTimerWidgetState();
}

class _TrialTimerWidgetState extends State<TrialTimerWidget> {
  Timer? _timer;
  int _remainingSeconds = 0;
  int? _trialEndsAt; // وقت الانتهاء الثابت القادم من السيرفر

  @override
  void initState() {
    super.initState();

    // 1. جلب وقت الانتهاء الثابت (Timestamp من 1970)
    _trialEndsAt = sl<SharedPreferenceStorage>().sharedPreferences.getInt(
      'trial_ends_at',
    );
    Logger().i(_trialEndsAt);
    if (_trialEndsAt != null) {
      _calculateAndStart();
    }
  }

  void _calculateAndStart() {
    // 2. حساب الفرق الحقيقي الآن (بناءً على الوقت الحالي)
    // نستخدم UTC لضمان الدقة حتى لو المستخدم غير وقت جهازه
    DateTime expiry = DateTime.fromMillisecondsSinceEpoch(
      _trialEndsAt! * 1000,
      isUtc: true,
    );
    DateTime now = DateTime.now().toUtc();

    Duration diff = expiry.difference(now);

    if (diff.isNegative) {
      _remainingSeconds = 0;
    } else {
      _remainingSeconds = diff.inSeconds;

      // 3. تشغيل التايمر للتحديث اللحظي
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remainingSeconds > 0) {
          setState(() {
            _remainingSeconds--;
          });
        } else {
          _timer?.cancel();
          setState(() {});
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ... بقية الـ build كما هي ...

  @override
  Widget build(BuildContext context) {
    // إذا انتهى الوقت تختفي الويدجت تماماً من الشاشة
    if (_remainingSeconds <= 0) return const SizedBox.shrink();

    // تحويل الثواني إلى تنسيق HH:MM:SS
    int hours = _remainingSeconds ~/ 3600;
    int minutes = (_remainingSeconds % 3600) ~/ 60;
    int seconds = _remainingSeconds % 60;

    String displayText =
        "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pink[400]!, Colors.orange[400]!],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.bolt, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            "تنتهي الفترة التجريبية بعد: $displayText",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => print("Upgrade Pressed"),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "ترقية",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
