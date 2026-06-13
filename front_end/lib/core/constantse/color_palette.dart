import 'package:flutter/material.dart';

class ColorsPalette {
  static const Color backgroundColor = Color(0xffe4eaf3);
  static const Color secondColor = Color(0xff00AEEF);
  static const Color primaryColor = Color(0xFF003366);

  static const Color primaryTextColor = Color(0xff333333);
  static const Color secondaryTextColor = Color(0xff7E8994);

  static const Color accentColor = Color(0xfff9d563);
  static const Color vip = Color(0xFFD4AF37);
  static const Color dividerColor = Color(0xffD3D3D3);
  static const Color boostedColor = Colors.purpleAccent;

  static const Color whaiteColor = Color(0xffFFFFFF);
  static const Color thirdColor = Color(0xfff2f4f9);

  static const Color fourthColor = Color(0xfff26b12);

  static const Color successColor = Color(0xff4CAF50); // أخضر للنجاح
  static const Color warningColor = Color(0xFFF9A825); // أصفر تنبيه
  static const Color dangerColor = Color(0xffD32F2F); // أحمر خطر
  final LinearGradient themeGradient = LinearGradient(
    colors: [primaryColor, secondColor],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
