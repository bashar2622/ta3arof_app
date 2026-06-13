import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart'; // الاستيراد الصحيح

class CoinFlyAnimation {
  static final _logger = Logger();

  static void start(BuildContext context, {required GlobalKey targetKey}) {
    // تأكد أن المفتاح موجود ومرتبط بعنصر على الشاشة
    if (targetKey.currentContext == null) {
      _logger.e(
        'Target Key is not attached to any context! Check if the wallet icon is visible.',
      );
      return;
    }

    try {
      final RenderBox renderBox =
          targetKey.currentContext!.findRenderObject() as RenderBox;
      final Offset targetOffset = renderBox.localToGlobal(Offset.zero);

      _logger.i('Animation Started - Target: $targetOffset');

      late OverlayEntry entry;
      entry = OverlayEntry(
        builder: (context) {
          return Stack(
            children: List.generate(10, (index) {
              return AnimatedCoinParticle(
                // ابدأ من وسط الشاشة تقريباً
                startOffset: Offset(
                  MediaQuery.of(context).size.width / 2,
                  MediaQuery.of(context).size.height / 2,
                ),
                targetOffset: targetOffset,
                onComplete: () {
                  if (index == 9) {
                    entry.remove();
                    _logger.d('Overlay Removed');
                  }
                },
                delay: index * 100,
              );
            }),
          );
        },
      );

      Overlay.of(context).insert(entry);
    } catch (e) {
      _logger.f('Error in Coin Animation: $e');
    }
  }
}

class AnimatedCoinParticle extends StatelessWidget {
  final Offset startOffset;
  final Offset targetOffset;
  final VoidCallback onComplete;
  final int delay;

  const AnimatedCoinParticle({
    super.key,
    required this.startOffset,
    required this.targetOffset,
    required this.onComplete,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(Duration(milliseconds: delay)),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox();
        }

        return TweenAnimationBuilder<Offset>(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInBack,
          tween: Tween(begin: startOffset, end: targetOffset),
          onEnd: onComplete,
          builder: (context, value, child) {
            return Positioned(
              left: value.dx,
              top: value.dy,
              child: const Icon(
                Icons.monetization_on,
                color: Colors.amber,
                size: 30,
              ),
            );
          },
        );
      },
    );
  }
}
