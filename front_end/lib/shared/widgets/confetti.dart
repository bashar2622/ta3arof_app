import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';

class CustomConfetti extends StatefulWidget {
  // نمرر الـ controller في حال أردنا التحكم به من الخارج،
  // ولكن الـ Widget سيهتم بتنظيفه.
  final ConfettiController controller;

  const CustomConfetti({super.key, required this.controller});

  @override
  State<CustomConfetti> createState() => _CustomConfettiState();
}

class _CustomConfettiState extends State<CustomConfetti> {
  @override
  void dispose() {
    // هذه هي اللحظة السحرية: عند إغلاق الـ Dialog، يتم مسح الـ Controller فوراً
    widget.controller.stop();
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConfettiWidget(
      confettiController: widget.controller,
      blastDirectionality: BlastDirectionality.explosive,
      shouldLoop: false,
      colors: const [
        ColorsPalette.secondColor,
        Colors.blue,
        Colors.purple,
        Colors.white,
      ],
      numberOfParticles: 30,
      gravity: 0.1,
    );
  }
}
