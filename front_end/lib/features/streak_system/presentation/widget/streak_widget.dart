import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ta3arof/data/models/streak_model.dart';
import 'package:ta3arof/features/streak_system/presentation/bloc/streak_bloc.dart';

class DynamicStreakWidget extends StatelessWidget {
  const DynamicStreakWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StreakBloc, StreakState>(
      builder: (context, state) {
        // إذا لم تكن هناك حملة نشطة، لا نعرض شيئاً
        if (state.status == StreakStatus.noCampaign ||
            state.streakModel == null) {
          return const SizedBox.shrink();
        }

        if (state.status == StreakStatus.failure) {
          return Text("خطأ: ${state.error}");
        }

        final model =
            state.streakModel ??
            StreakModel(
              currentDay: 1,
              totalDays: 7,
              isCompleted: false,
              canCheckIn: false,
              rewards: [],
            );
        final streak = model.currentDay;
        final total = model.totalDays;

        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text("🔥", style: TextStyle(fontSize: 24))
                              .animate(onPlay: (c) => c.repeat(reverse: true))
                              .scale(
                                end: const Offset(1.2, 1.2),
                                duration: 800.ms,
                              ),
                          const SizedBox(width: 10),
                          Text(
                            "$streak يوم مستمر",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          model.dailyMessage == ''
                              ? SizedBox.shrink()
                              : Text(
                                  "("
                                  ''
                                  ')',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ),
                  // عرض النسبة المئوية
                  Text(
                    "${((streak / total) * 100).toInt()}%",
                    style: TextStyle(
                      color: Colors.orange.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                model.isCompleted
                    ? "تهانينا! أكملت التحدي 🎉"
                    : "الجائزة القادمة في اليوم ${model.rewards.firstWhere(
                        (r) => r.dayNumber > streak, // نبحث عن اليوم القادم فقط
                        orElse: () => model.rewards.last, // إذا لم يوجد قادم، نعرض آخر جائزة (مثل يوم 7)
                      ).dayNumber} 🎁",
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
              const SizedBox(height: 24),

              /// Progress Bar with Icons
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
                    scrollDirection: Axis.horizontal, // ✅ مهم جداً
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(total, (index) {
                        bool isDone = index < streak;
                        bool isLast = index == total - 1;
                        bool isCurrent = index == streak;
                        bool hasReward = model.rewards.any(
                          (r) => r.dayNumber == (index + 1),
                        );
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: Column(
                            children: [
                              const SizedBox(height: 4),
                              Badge(
                                backgroundColor: Colors.transparent,
                                isLabelVisible: hasReward ? true : false,
                                label: !hasReward
                                    ? null
                                    : Builder(
                                        builder: (context) {
                                          // البحث إذا كان رقم هذا اليوم (index + 1) موجود في قائمة الجوائز

                                          if (hasReward) {
                                            if (isDone) {
                                              return const Icon(
                                                FontAwesomeIcons.gift,
                                                size: 14,
                                                color: Colors.redAccent,
                                              );
                                            }
                                            return const Icon(
                                                  FontAwesomeIcons.gift,
                                                  size: 14,
                                                  color: Colors.redAccent,
                                                )
                                                .animate(
                                                  onPlay: (c) => c.repeat(),
                                                )
                                                .shake(
                                                  duration: 2.seconds,
                                                  hz: 2,
                                                ); // حركة اهتزاز بسيطة للهدية
                                          }
                                          return const SizedBox(
                                            //  height: 14,
                                          ); // مساحة فارغة للحفاظ على المحاذاة
                                        },
                                      ),
                                child: AnimatedContainer(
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
                                              color: Colors.orange.withValues(
                                                alpha: 0.3,
                                              ),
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
                                                  color: Colors.grey[400],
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
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
