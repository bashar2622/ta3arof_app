import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HelperW extends StatelessWidget {
  const HelperW({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: Test());
  }
}

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  final GlobalKey coinsKey = GlobalKey();
  final GlobalKey startKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F172A),
      body: SafeArea(
        child: Column(
          children: [
            // 🔥 Top Coins Icon
            Padding(
              padding: const EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    FontAwesomeIcons.coins,
                    key: coinsKey,
                    size: 35,
                    color: Colors.amber,
                  ),
                ),
              ),
            ),

            const Spacer(),

            // 🚀 Button
            GestureDetector(
              key: startKey,
              onTap: () {
                CoinsAnimation.start(context, startKey, coinsKey);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    colors: [Color(0xff7C3AED), Color(0xffA855F7)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Text(
                  "Collect Coins",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class CoinsAnimation {
  static void start(
    BuildContext context,
    GlobalKey startKey,
    GlobalKey targetKey,
  ) {
    final overlay = Overlay.of(context);

    // 🎯 Target position
    final RenderBox targetBox =
        targetKey.currentContext!.findRenderObject() as RenderBox;

    final target = targetBox.localToGlobal(Offset.zero);

    // 🚀 Start position
    final RenderBox startBox =
        startKey.currentContext!.findRenderObject() as RenderBox;

    final start = startBox.localToGlobal(Offset.zero);

    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: List.generate(
            15,
            (index) => FlyingCoin(
              delay: index * 80,
              start: start,
              end: target,
              onComplete: () {
                if (index == 14) {
                  entry.remove();
                }
              },
            ),
          ),
        );
      },
    );

    overlay.insert(entry);
  }
}

class FlyingCoin extends StatefulWidget {
  final Offset start;
  final Offset end;
  final int delay;
  final VoidCallback onComplete;

  const FlyingCoin({
    super.key,
    required this.start,
    required this.end,
    required this.delay,
    required this.onComplete,
  });

  @override
  State<FlyingCoin> createState() => _FlyingCoinState();
}

class _FlyingCoinState extends State<FlyingCoin>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> animation;

  final random = Random();

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    animation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOutCubic,
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) {
        controller.forward().then((_) {
          widget.onComplete();
        });
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final t = animation.value;

        // 🎲 Random curve movement
        final curveX = sin(t * pi) * (random.nextDouble() * 120 - 60);

        final dx = lerpDouble(widget.start.dx, widget.end.dx, t)! + curveX;

        final dy = lerpDouble(widget.start.dy, widget.end.dy, t)!;

        return Positioned(
          left: dx,
          top: dy,
          child: Transform.rotate(
            angle: t * pi * 4,
            child: Transform.scale(
              scale: 1 - (t * 0.3),
              child: Opacity(
                opacity: 1 - t * 0.2,
                child: const Icon(
                  Icons.monetization_on,
                  color: Colors.amber,
                  size: 28,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
