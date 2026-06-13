import 'dart:async';

import 'package:flutter/material.dart';

class VipCountdownWidget extends StatefulWidget {
  final String vipUntil;
  final String serverTime; // الوقت الفعلي من السيرفر لحظة جلب البيانات

  const VipCountdownWidget({
    super.key,
    required this.vipUntil,
    required this.serverTime,
  });

  @override
  _VipCountdownWidgetState createState() => _VipCountdownWidgetState();
}

class _VipCountdownWidgetState extends State<VipCountdownWidget> {
  Timer? _timer;

  // 1. إعطاء قيمة ابتدائية بدلاً من late لتجنب خطأ الـ Null Check
  Duration _remainingTime = Duration.zero;

  // 2. حساب الفارق بين ساعة الهاتف وساعة السيرفر
  late Duration _serverOffset;

  @override
  void initState() {
    super.initState();

    // حساب الفرق مرة واحدة عند التشغيل
    try {
      final sTime = DateTime.parse(widget.serverTime);
      _serverOffset = sTime.difference(DateTime.now());
    } catch (e) {
      _serverOffset = Duration.zero;
    }

    _startCountdown();
  }

  void _startCountdown() {
    _calculateRemainingTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _calculateRemainingTime();
    });
  }

  void _calculateRemainingTime() {
    try {
      final expiryDate = DateTime.parse(widget.vipUntil);

      // الوقت الحالي "المصحح" بناءً على وقت السيرفر
      final nowCorrected = DateTime.now().add(_serverOffset);

      if (mounted) {
        setState(() {
          _remainingTime = expiryDate.difference(nowCorrected);
        });
      }
    } catch (e) {
      debugPrint("Error parsing dates: $e");
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 3. التحقق من القيمة قبل العرض
    if (_remainingTime.isNegative || _remainingTime == Duration.zero) {
      return const SizedBox.shrink();
    }

    String days = _remainingTime.inDays.toString().padLeft(2, '0');
    String hours = (_remainingTime.inHours % 24).toString().padLeft(2, '0');
    String minutes = (_remainingTime.inMinutes % 60).toString().padLeft(2, '0');
    String seconds = (_remainingTime.inSeconds % 60).toString().padLeft(2, '0');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber, width: 1),
        boxShadow: [
          BoxShadow(color: Colors.amber.withOpacity(0.2), blurRadius: 4),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.workspace_premium, size: 16, color: Colors.amber),
          const SizedBox(width: 4),
          Text(
            "متبقي",
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
              fontFamily: 'monospace', // لضمان ثبات الأرقام أثناء الحركة
            ),
          ),
          const SizedBox(width: 4),
          Text(
            "$days:$hours:$minutes:$seconds",
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
              fontFamily: 'monospace', // لضمان ثبات الأرقام أثناء الحركة
            ),
          ),
        ],
      ),
    );
  }
}
