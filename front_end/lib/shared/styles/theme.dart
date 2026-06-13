import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';
import 'package:ta3arof/core/utils/responsive/app_scale.dart';

/**final sem = Theme.of(context).extension<AppSemanticColors>()!;

Text("Saved", style: TextStyle(color: sem.success));
Text("Warning!", style: TextStyle(color: sem.warning));
Text("Error", style: TextStyle(color: sem.danger)); */

ThemeData buildResponsiveTheme(AppScale s, ThemeData base) {
  return base.copyWith(
    textTheme: base.textTheme.apply(fontSizeFactor: s.scale),
    iconTheme: base.iconTheme.copyWith(size: s.icon(24)),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(0, s.buttonHeight(48)),
        padding: EdgeInsets.symmetric(horizontal: s.space(20)),
        textStyle: TextStyle(fontSize: s.text(16), fontWeight: FontWeight.w600),
      ),
    ),
  );
}

final ColorScheme lightColorScheme = const ColorScheme(
  brightness: Brightness.light,

  // Brand
  primary: ColorsPalette.primaryColor,
  onPrimary: ColorsPalette.whaiteColor,

  secondary: ColorsPalette.secondColor,
  onSecondary: ColorsPalette.whaiteColor,

  // Surfaces
  surface: ColorsPalette.backgroundColor,
  onSurface: ColorsPalette.primaryTextColor,

  // Backgrounds
  surfaceContainer: ColorsPalette.thirdColor,

  // Borders
  outline: ColorsPalette.dividerColor,

  // Error
  error: ColorsPalette.dangerColor,
  onError: ColorsPalette.whaiteColor,

  // Extra semantic accent
  tertiary: ColorsPalette.accentColor,

  onTertiary: ColorsPalette.whaiteColor,
);

final TextTheme lightTextTheme = TextTheme(
  // 👑 عناوين كبيرة
  displayLarge: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
  displayMedium: const TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.2,
  ),
  displaySmall: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),

  // 🧭 عناوين أقسام
  headlineLarge: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
  headlineMedium: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
  headlineSmall: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),

  // 📝 نصوص عامة
  bodyLarge: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  bodyMedium: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
  bodySmall: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),

  // 🔘 أزرار / CTA
  labelLarge: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  labelMedium: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  labelSmall: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),

  // ✏️ عناوين الحقول / Hints
  titleLarge: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
  titleMedium: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
  titleSmall: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
);

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  fontFamily: 'Tajawal',

  colorScheme: lightColorScheme,
  primaryColor: ColorsPalette.primaryColor,

  scaffoldBackgroundColor: ColorsPalette.backgroundColor,
  canvasColor: ColorsPalette.whaiteColor,
  cardColor: ColorsPalette.thirdColor,
  dividerColor: ColorsPalette.dividerColor,

  iconTheme: const IconThemeData(color: ColorsPalette.secondaryTextColor),

  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: ColorsPalette.thirdColor,
    selectedIconTheme: IconThemeData(color: ColorsPalette.primaryColor),
    unselectedIconTheme: IconThemeData(color: ColorsPalette.secondaryTextColor),
  ),

  inputDecorationTheme: InputDecorationTheme(
    fillColor: ColorsPalette.thirdColor,
    filled: true,
    labelStyle: TextStyle(color: lightColorScheme.onSurface),
    hintStyle: TextStyle(color: ColorsPalette.secondaryTextColor),
    enabledBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ColorsPalette.dividerColor, width: 1.3),
    ),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ColorsPalette.primaryColor, width: 1.6),
    ),
  ),

  textTheme: lightTextTheme,

  extensions: const [
    AppSemanticColors(
      success: ColorsPalette.successColor,
      warning: ColorsPalette.warningColor,
      danger: ColorsPalette.dangerColor,
    ),
  ],
);

class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  final Color success;
  final Color warning;
  final Color danger;

  const AppSemanticColors({
    required this.success,
    required this.warning,
    required this.danger,
  });

  @override
  AppSemanticColors copyWith({Color? success, Color? warning, Color? danger}) {
    return AppSemanticColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  AppSemanticColors lerp(
    covariant ThemeExtension<AppSemanticColors>? other,
    double t,
  ) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

ThemeData darkTheme = ThemeData(
  //   brightness: Brightness.dark,
  //   fontFamily: 'Tajawal',
  //   colorScheme: darkColorScheme,
  //   inputDecorationTheme: InputDecorationTheme(
  //     labelStyle: TextStyle(color: darkColorScheme.onSurface),
  //     fillColor: darkColorScheme.surfaceContainer,
  //     enabledBorder: OutlineInputBorder(
  //       borderSide: BorderSide(color: darkColorScheme.surface, width: 1.5),
  //       borderRadius: BorderRadius.circular(5),
  //     ),
  //     focusedBorder: OutlineInputBorder(
  //       borderSide: BorderSide(color: darkColorScheme.onSurface, width: 1.5),
  //       borderRadius: BorderRadius.circular(5),
  //     ),
  //   ),
  //   primaryColor: darkColorScheme.primary,
  //   scaffoldBackgroundColor: darkColorScheme.onSurface,
  //   appBarTheme: AppBarTheme(
  //     backgroundColor: darkColorScheme.onSurface,
  //     foregroundColor: Colors.white,
  //     elevation: 0,
  //   ),
  //   iconTheme: const IconThemeData(color: Colors.white),
  //   textTheme: TextTheme(
  //     displayLarge: TextStyle(
  //       fontSize: 32,
  //       fontWeight: FontWeight.bold,
  //       color: darkColorScheme.onSurface,
  //     ),
  //     displayMedium: TextStyle(
  //       fontSize: 28,
  //       fontWeight: FontWeight.bold,
  //       color: darkColorScheme.onSurface,
  //     ),
  //     displaySmall: TextStyle(
  //       fontSize: 24,
  //       fontWeight: FontWeight.w600,
  //       color: darkColorScheme.onSurface,
  //     ),
  //     titleMedium: TextStyle(
  //       fontSize: 20,
  //       fontWeight: FontWeight.w500,
  //       color: darkColorScheme.onSurface,
  //     ),
  //     titleSmall: TextStyle(
  //       fontSize: 18,
  //       fontWeight: FontWeight.w500,
  //       color: darkColorScheme.secondary,
  //     ),
  //     bodyLarge: TextStyle(
  //       fontSize: 16,
  //       fontWeight: FontWeight.normal,
  //       color: darkColorScheme.onSurface,
  //     ),
  //     bodyMedium: TextStyle(
  //       fontSize: 14,
  //       fontWeight: FontWeight.normal,
  //       color: darkColorScheme.onSurface,
  //     ),
  //     bodySmall: TextStyle(
  //       fontSize: 12,
  //       fontWeight: FontWeight.normal,
  //       color: darkColorScheme.secondary,
  //     ),
  //     labelLarge: TextStyle(
  //       fontSize: 16,
  //       fontWeight: FontWeight.bold,
  //       color: darkColorScheme.onSurface,
  //     ),
  //   ),
);
