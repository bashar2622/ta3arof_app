import 'package:flutter/material.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';

import 'package:ta3arof/features/l10n/app_localizations.dart';

extension ContextExt on BuildContext {
  // 1. الوصول للثيم (Theme)
  ThemeData get theme => Theme.of(this);

  // 2. الوصول للألوان (ColorScheme) لسهولة كتابة context.colorScheme.primary
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // 3. الوصول للنصوص المترجمة (Localization)
  AppLocalizations get appLocale => AppLocalizations.of(this)!;

  // 4. الوصول لمقاسات الشاشة (MediaQuery)
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  // 5. الوصول لـ AppScale الخاص بك تلقائياً بناءً على عرض الشاشة
  AppScale get appScale => AppScale(MediaQuery.of(this).size.width);

  // 6. وظائف مساعدة مثل إغلاق الكيبورد
  void unfocus() => FocusScope.of(this).unfocus();
}
