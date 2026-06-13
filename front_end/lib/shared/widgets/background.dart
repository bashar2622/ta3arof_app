import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/app_constantce.dart';

class Background extends StatelessWidget {
  const Background({super.key});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Image.asset(
        AppConstantce.backgroundImage,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
