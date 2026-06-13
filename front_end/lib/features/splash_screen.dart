import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/shared/widgets/logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => FlutterNativeSplash.remove(),
    );

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Logo(isAnimated: true, scale: 1),
            SizedBox(height: 30),
            Text(
                  'Ta3arof',
                  style: TextStyle(
                    fontSize: 32, // الخط دائماً بياخد نسبة من حجم اللوغو
                    fontWeight: FontWeight.bold,
                    color: ColorsPalette.primaryColor,
                  ),
                )
                .animate(target: 1)
                .fadeIn(delay: 500.ms)
                .slideY(begin: 0.5, end: 0),
          ],
        ), // تشغيل الأنيميشن
      ),
    );
  }
}
