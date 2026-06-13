import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:ta3arof/data/models/streak_model.dart';
import 'package:ta3arof/features/streak_system/presentation/bloc/streak_bloc.dart';

class StreakTopBanner extends StatefulWidget {
  final int streak;
  final VoidCallback onClose;
  final StreakState state;

  const StreakTopBanner({
    super.key,
    required this.state,
    required this.streak,
    required this.onClose,
  });

  @override
  State<StreakTopBanner> createState() => _StreakTopBannerState();
}

class _StreakTopBannerState extends State<StreakTopBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, -1.5),
      end: const Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void close() async {
    await _controller.reverse();
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final model = widget.state.streakModel;

    // 2. إذا كان الموديل نل (لأي سبب تقني)، لا ترسم شيئاً (SizedBox.shrink)
    if (model == null) {
      return const SizedBox.shrink();
    }

    // 3. الآن يمكنك القراءة بأمان لأننا تأكدنا أنه ليس نل
    final streak = model.currentDay;
    final total = model.totalDays;

    final hasRewardToday = model.rewards.isNotEmpty
        ? model.rewards.any((r) => r.dayNumber == model.currentDay)
        : false;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (hasRewardToday || model.isCompleted)
          Positioned(
            child: Container(
              color: Colors.grey
                  .withValues(), // تعتيم الخلفية لتركيز النظر على الجائزة
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4), // تغبيش الخلفية
                child: Align(
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 1. الجزء العلوي: الأنيميشن الكبير
                      Lottie.asset(
                        model.isCompleted
                            ? 'assets/lottie/Trophy.json'
                            : 'assets/lottie/Trophy.json',
                        width: 220,
                        height: 220,
                        repeat: true,
                      ),
                      //.animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                      const SizedBox(height: 10),

                      // 2. بطاقة الإنجاز (Achievement Card)
                      Container(
                            margin: const EdgeInsets.symmetric(horizontal: 40),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFFD700),
                                  Color(0xFFFFA500),
                                ], // تدرج ذهبي وبرتقالي
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withValues(alpha: 0.5),
                                  blurRadius: 25,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Text(
                                  model.isCompleted
                                      ? "بطل التحدي!"
                                      : "إنجاز جديد!",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.stars_rounded,
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      "+${model.rewards.firstWhere(
                                        (r) => r.dayNumber == streak,
                                        orElse: () => StreakRewardModel(id: 1000, dayNumber: 0, value: 0, rewardType: 'points'), // Fallback reward
                                      ).value} نقطة",
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                          .animate()
                          .slideY(begin: 0.5, end: 0, duration: 500.ms)
                          .fadeIn(),

                      const SizedBox(height: 24),

                      // 3. رسالة تشجيعية تحت الجائزة
                      Text(
                            model.dailyMessage ?? "استمر في التألق!",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              shadows: [
                                Shadow(color: Colors.black45, blurRadius: 10),
                              ],
                            ),
                          )
                          .animate(delay: 800.ms)
                          .fadeIn()
                          .moveY(begin: 10, end: 0),

                      const SizedBox(height: 40),

                      // زر "تم" أو اضغط للإغلاق
                      Text(
                            "اسحب للأعلى للإغلاق",
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontSize: 12,
                            ),
                          )
                          .animate(onPlay: (c) => c.repeat(reverse: true))
                          .fadeIn(delay: 2.seconds),
                    ],
                  ),
                ),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms),

        // الـ Lottie الأصلي في الزاوية (سيبقى كما هو)
        Positioned(
          top: 32,
          right: 16,
          left: 16,
          child: SlideTransition(
            position: _slide,
            child: Material(
              color: Colors.transparent,
              child: GestureDetector(
                onVerticalDragUpdate: (details) {
                  if (details.delta.dy < -5) {
                    close(); // swipe up dismiss
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange, Colors.deepOrange],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .2),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          /// 🔥 animated fire
                          const Text("🔥", style: TextStyle(fontSize: 26))
                              .animate(onPlay: (c) => c.repeat(reverse: true))
                              .scale(end: const Offset(1.2, 1.2)),

                          const SizedBox(width: 12),

                          /// text
                          Expanded(
                            child: // ابحث عن الـ Column الذي يحتوي على النصوص وقم بتعديله كالتالي:
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  model.isCompleted
                                      ? "أنجزت المهمة بنجاح! 🎉"
                                      : "${widget.streak} يوم متواصل!",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  model.isCompleted
                                      ? "حصلت على الكأس الذهبي 🏆"
                                      : (hasRewardToday
                                            ? "مبروك! حصلت على جائزة اليوم 🎁"
                                            : "استمر لتحصل على مكافأة 🎁"),
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),

                          /// close
                          GestureDetector(
                            onTap: close,
                            child: const Icon(Icons.close, color: Colors.white),
                          ),
                        ],
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // الخلفية الرمادية للخط
                          Container(
                            width: double.infinity,
                            height: 6,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          // النقاط الديناميكية
                          SingleChildScrollView(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(total, (index) {
                                bool isDone = index < streak;
                                bool isLast = index == total - 1;
                                bool isCurrent = index == streak;

                                return Column(
                                  children: [
                                    AnimatedContainer(
                                      duration: 500.ms,
                                      width: isLast ? 35 : 28,
                                      height: isLast ? 35 : 28,
                                      decoration: BoxDecoration(
                                        color: isDone
                                            ? Colors.orange
                                            : (isCurrent
                                                  ? Colors.orange.withValues(
                                                      alpha: 0.2,
                                                    )
                                                  : Colors.white),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isDone
                                              ? Colors.orange
                                              : Colors.grey[300]!,
                                          width: 2,
                                        ),
                                        boxShadow: isCurrent
                                            ? [
                                                BoxShadow(
                                                  color: Colors.orange
                                                      .withValues(alpha: 0.3),
                                                  blurRadius: 8,
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: Center(
                                        child: isDone
                                            ? const Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 16,
                                              )
                                            : (isLast
                                                  ? Icon(
                                                      FontAwesomeIcons.trophy,
                                                      size: 14,
                                                      // إذا اكتمل، اجعل الكأس باللون الذهبي
                                                      color: model.isCompleted
                                                          ? Colors.amber
                                                          : Colors.grey[400],
                                                    )
                                                  : Text(
                                                      "${index + 1}",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color: Colors.grey[500],
                                                      ),
                                                    )),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        //  if (widget.state.streakModel!.isCompleted)
      ],
    );
  }
}
