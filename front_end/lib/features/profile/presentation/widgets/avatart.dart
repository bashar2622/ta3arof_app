import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';

class BoostedAvatar extends StatefulWidget {
  final ThemeData theme;
  final String imageUrl;
  final double size;
  final bool isBoosted;
  const BoostedAvatar({
    super.key,
    required this.isBoosted,
    required this.theme,
    required this.imageUrl,
    this.size = 70,
  });

  @override
  State<BoostedAvatar> createState() => _BoostedAvatarState();
}

class _BoostedAvatarState extends State<BoostedAvatar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(); // 🔥 continuous animation
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            /// 🔥 Glow effect
            if (widget.isBoosted) ...[
              Container(
                width: widget.size + 20,
                height: widget.size + 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    startAngle: 0,
                    endAngle: 6.28,
                    transform: GradientRotation(_controller.value * 6.28),
                    colors: const [
                      Colors.purple,
                      Colors.blue,
                      Colors.pink,
                      Colors.purple,
                    ],
                  ),
                ),
              ),

              /// 🔥 Blur glow
              Container(
                width: widget.size + 25,
                height: widget.size + 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withValues(alpha: 0.6),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),
            ],

            /// 👤 Avatar
            Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                image: DecorationImage(
                  image: NetworkImage(widget.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (widget.isBoosted)
              Positioned(
                bottom: -5,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "مُحسّن الآن",
                    style: widget.theme.textTheme.bodySmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 8,
                      // 4. تغيير لون الاسم إذا كان VIP فقط
                      color: ColorsPalette.whaiteColor,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
