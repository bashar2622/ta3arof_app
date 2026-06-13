import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';

class OpacityLayer extends StatelessWidget {
  const OpacityLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: ColorsPalette.backgroundColor.withValues(alpha: 0.7),
      ),
    );
  }
}
