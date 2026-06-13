import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:logger/logger.dart';
import 'package:rxdart/rxdart.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/function/spin.dart';
import 'package:ta3arof/features/streak_system/data/model/prize_model.dart';
import 'package:ta3arof/features/streak_system/data/model/spin_result_model.dart';

class DailySpinner extends StatefulWidget {
  final VoidCallback onClose; // تم تغيير الاسم ليكون أوضح
  const DailySpinner({super.key, required this.onClose});

  @override
  _DailySpinnerState createState() => _DailySpinnerState();
}

class _DailySpinnerState extends State<DailySpinner> {
  bool isSpinning = false;
  bool canSpin = false;
  List<PrizeModel> prizes = [];

  // التحكم في العجلة عبر الـ Index
  final BehaviorSubject<int> selected = BehaviorSubject<int>();

  @override
  void initState() {
    super.initState();
    _initialFetch();
  }

  // جلب البيانات الأولية (هل يمكنه اللعب + قائمة الجوائز)
  Future<void> _initialFetch() async {
    bool userCanSpin = await Spin.canUserSpin();
    await _getAvailablePrizes();
    if (mounted) {
      setState(() {
        canSpin = userCanSpin;
      });
    }
  }

  Future<void> _getAvailablePrizes() async {
    try {
      final response = await sl<ApiConsumer>().get(EndPoint.prizes);
      if (response['success'] == true || response['status'] == true) {
        setState(() {
          prizes = List<PrizeModel>.from(
            response['data'].map((e) => PrizeModel.fromJson(e)),
          );
        });
        Logger().i(prizes);
      }
    } catch (e) {
      Logger().e("Error fetching prizes: $e");
    }
  }

  @override
  void dispose() {
    selected.close();
    super.dispose();
  }

  // --- المنطق المحدث لـ التعامل مع الفوز ---
  void _handleWin(PrizeModel wonPrize) {
    setState(() => isSpinning = false);
    Spin.markAsSpun(); // حفظ المحاولة محلياً

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("🎉 مبروك الفوز", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("لقد حصلت على:"),
            const SizedBox(height: 15),
            // هنا نعرض الاسم القادم من الموديل (مثلاً: 100 نقطة أو وسام البومة)
            Text(
              wonPrize.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
              textAlign: TextAlign.center,
            ),
            if (wonPrize.type == 'badge')
              const Icon(Icons.verified_user, size: 50, color: Colors.blue),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                widget.onClose(); // إغلاق الواجهة بالكامل
              },
              child: const Text("رائع!"),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withValues(alpha: 0.7),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Center(
            child: prizes.isEmpty
                ? const CircularProgressIndicator(color: Colors.white)
                : _buildSpinnerCard(),
          ),
        ),
      ),
    );
  }

  Widget _buildSpinnerCard() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "حظك اليومي 🎁",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // حل مشكلة الـ Exception: لا نبني العجلة إلا إذا كان هناك جوائز
          if (prizes.length > 1)
            SizedBox(
              height: 300,
              child: FortuneWheel(
                selected: selected.stream,

                animateFirst: false, // لا تجعلها تدور فور فتح الصفحة
                duration: const Duration(
                  seconds: 5,
                ), // مدة الدوران (5 ثوانٍ تعطي شعوراً بالحماس)
                rotationCount:
                    10, // عدد اللفات الكاملة قبل التوقف (لتكون سريعة ثم تبطئ)
                curve: Curves.easeInOutCubic,
                items: [
                  for (var prize in prizes)
                    FortuneItem(
                      // هنا نعرض اسم الجائزة داخل العجلة
                      child: Text(
                        prize.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: FortuneItemStyle(
                        color: prizes.indexOf(prize) % 2 == 0
                            ? Color(0xfff57c00)
                            : Colors.deepOrangeAccent,
                      ),
                    ),
                ],
                onAnimationEnd: () => _handleWin(prizes[selected.value]),
              ),
            )
          else
            const SizedBox(
              height: 300,
              child: Center(child: Text("يتم تجهيز الجوائز...")),
            ),

          const SizedBox(height: 25),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: canSpin
                  ? ColorsPalette.primaryColor
                  : Colors.grey,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed:
                _startSpinning, //(isSpinning || !canSpin) ? null : _startSpinning,
            child: Text(isSpinning ? "جاري الدوران..." : "إبدأ الآن"),
          ),

          TextButton(
            onPressed: () => widget.onClose(),
            child: const Text("إغلاق", style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    ).animate().scale(curve: Curves.easeOutBack);
  }

  // ميثود بدء الدوران (الربط مع السيرفر)
  Future<void> _startSpinning() async {
    if (isSpinning) return;

    setState(() {
      isSpinning = true;
    });

    // 1. نبدأ دوران وهمي سريع (اختياري: يمكنك تمرير index بعيد جداً)
    // أو ببساطة انتظر الرد مع إبقاء الواجهة متفاعلة

    try {
      // 2. طلب النتيجة من السيرفر
      final response = await sl<ApiConsumer>().get(EndPoint.spin);
      final data = SpinResultModel.fromJson(response);

      // 3. تمرير الـ index الحقيقي القادم من السيرفر
      // العجلة ستكمل دورانها وتتوقف بسلاسة عند هذا الرقم
      selected.add(data.winningIndex);
      Logger().i(response);
    } catch (e) {
      setState(() => isSpinning = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("عذراً، حدث خطأ في الاتصال")),
      );
    }
  }
}
