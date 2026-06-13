import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/utils/function/store_dilaog.dart';
import 'package:ta3arof/features/store/presentation/state_managment/store_bloc.dart';
import 'package:ta3arof/features/streak_system/data/model/prize_model.dart';

class PrizesSection extends StatelessWidget {
  final List<PrizeModel> prizes;

  const PrizesSection({super.key, required this.prizes});

  @override
  Widget build(BuildContext context) {
    // استخدمنا LayoutBuilder لجعل التصميم يستجيب لحجم الشاشة
    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: prizes.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            // 3 أعمدة تعطي مساحة كافية للنصوص العربية والزر
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            // نسبة العرض للطول لجعل الكرت مستطيل متناسق
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            return Tooltip(
              message: prizes[index].description,
              child: PrizeCard(prize: prizes[index])
                  .animate()
                  .fadeIn(duration: 400.ms, delay: (index * 50).ms)
                  .moveY(begin: 20, end: 0),
            );
          },
        );
      },
    );
  }
}

class PrizeCard extends StatelessWidget {
  final PrizeModel prize;

  const PrizeCard({super.key, required this.prize});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          // الديكور الخارجي للكرت
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [
                Color(0xff1e3c72),
                Color(0xff2a5298),
              ], // ألوان أكثر عمقاً وفخامة
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // 1. قسم الأيقونة (يأخذ المساحة الأكبر المتاحة)
              Expanded(
                flex: 4,
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(10),
                    child: FittedBox(
                      // لضمان عدم خروج الإيموجي عن الدائرة
                      child: CachedNetworkImage(
                        imageUrl: EndPoint.images + prize.icon,
                      ),
                    ),
                  ),
                ),
              ),

              // 2. قسم النصوص والزر
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // اسم الجائزة مع حماية من الـ Overflow
                      Text(
                        prize.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // السعر
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${prize.priceInPoints} نقطة",
                          style: const TextStyle(
                            color: Colors.orangeAccent,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      // زر الاستبدال (تصميم مدمج ليوفر مساحة)
                      SizedBox(
                        width: double.infinity,
                        height: 30, // طول ثابت للزر لمنع الـ Overflow
                        child: ElevatedButton(
                          onPressed: () {
                            StoreDilaog.showConfirmationDialog(
                              context,
                              prize.id,
                              prize.priceInPoints.toString(),
                              prize.name.toString(),
                              () {
                                context.read<StoreBloc>().add(
                                  ExchangePrizeEvent(id: prize.id),
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.blue[900],
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "استبدال",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // بادج "شائع" بتصميم أنيق
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: const BoxDecoration(
              color: Colors.redAccent,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: const Text('🔥', style: TextStyle(fontSize: 10)),
          ),
        ),
      ],
    );
  }
}
