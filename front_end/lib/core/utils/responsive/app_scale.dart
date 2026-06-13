class AppScale {
  final double width;

  AppScale(this.width);

  double get scale {
    // الأجهزة الصغيرة جدًا
    if (width < 360) return 0.85;

    // التدرج بين 360 و 412 (أصغر من جهازك المرجعي)
    if (width >= 360 && width < 412) {
      return 0.85 + (width - 360) * (1.0 - 0.85) / (412 - 360);
    }

    // هذا هو جهازك المرجعي
    if (width == 412) return 1.0;

    // التدرج بين 412 و 600
    if (width > 412 && width < 600) {
      return 1.0 + (width - 412) * (1.1 - 1.0) / (600 - 412);
    }

    // تدرج للأجهزة الأكبر
    if (width >= 600 && width < 900) {
      return 1.1 + (width - 600) * (1.2 - 1.1) / (900 - 600);
    }

    if (width >= 900 && width < 1200) {
      return 1.2 + (width - 900) * (1.35 - 1.2) / (1200 - 900);
    }

    if (width >= 1200 && width < 1600) {
      return 1.35 + (width - 1200) * (1.5 - 1.35) / (1600 - 1200);
    }

    if (width >= 1600 && width < 2500) {
      return 1.5 + (width - 1600) * (1.8 - 1.5) / (2500 - 1600);
    }

    return 1.8;
  }

  // Helpers

  double text(double base) => base * scale;

  /// أيقونات (أقل تضخيم من النص)
  double icon(double base) => base * (scale * 0.85);

  /// أزرار
  double buttonHeight(double base) => base * scale;

  /// Padding / Margin
  double space(double base) => base * scale;

  /// عرض النصوص
  double textWidth(double base) => base * scale;

  /// عرض الأيقونات بشكل متوازن
  double iconWidth(double base) => base * (scale * 0.8);

  double radius(double base) => base * scale;
}
