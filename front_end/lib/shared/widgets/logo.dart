import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Logo extends StatelessWidget {
  final bool isAnimated;
  final double scale; // معامل لتصغير أو تكبير اللوغو (مثلاً 1.0 للحجم الكامل)

  const Logo({super.key, this.isAnimated = false, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    // نعتمد على عرض الشاشة لتحديد الحجم الأساسي
    final double screenWidth = MediaQuery.of(context).size.width;

    // اللوغو رح ياخد 60% من عرض الشاشة كحد أقصى، مضروباً في معامل الـ scale
    final double baseSize = screenWidth / 2.5;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // 1. جهة البصمة
            _buildPart(
              'assets/images/first_part_logo.png',
              baseSize,
              isAnimated ? (a) => a.fadeIn(duration: 1000.ms) : null,
            ),

            // 2. الدوائر
            _buildPart(
              'assets/images/second_part_logo.png',
              baseSize,
              isAnimated
                  ? (a) => a
                        .fadeIn(delay: 500.ms)
                        .shimmer(duration: 1500.ms, color: Colors.white30)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          curve: Curves.elasticOut,
                        )
                  : null,
            ),

            // 3. السهم
            _buildPart(
              'assets/images/third_part_logo.png',
              baseSize,
              isAnimated
                  ? (a) => a
                        .fadeIn(delay: 1200.ms)
                        .slideX(begin: -0.2, curve: Curves.fastOutSlowIn)
                  : null,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPart(
    String path,
    double size,
    Animate Function(Animate)? effect,
  ) {
    Widget img = Container(
      constraints: BoxConstraints(maxWidth: 400),
      child: Image.asset(
        path,
        width: size,
        height: size, // نحدد الطول والعرض لضمان الـ Stack المثالي
        fit: BoxFit.contain,
      ),
    );
    if (effect != null) {
      return effect(img.animate());
    }
    return img;
  }
}
