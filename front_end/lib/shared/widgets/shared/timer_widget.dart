import 'package:flutter/material.dart';
import 'package:slide_countdown/slide_countdown.dart';

class TimerWidget extends StatelessWidget {
  final DateTime bonusEndsAt;
  const TimerWidget({super.key, required this.bonusEndsAt});

  @override
  Widget build(BuildContext context) {
    final Duration remainingTime = bonusEndsAt.difference(DateTime.now());

    return Directionality(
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
        separatorStyle: const TextStyle(color: Colors.amber, fontSize: 10),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        onDone: () {
          // يمكنك هنا استدعاء setState لتحديث الواجهة وإخفاء البونص فور انتهاء الوقت
        },
      ),
    );
  }
}
