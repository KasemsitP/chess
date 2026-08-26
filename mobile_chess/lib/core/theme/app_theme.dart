import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class AppTheme {
  static final darkThemeData = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPalette.backgroundColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppPalette.accentColor,
      brightness: Brightness.dark,
      surface: AppPalette.surfaceColor,
    ),
    appBarTheme: const AppBarTheme(backgroundColor: AppPalette.backgroundColor),
  );

  static final lightThemeData = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppPalette.paper1,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppPalette.accentColor,
      brightness: Brightness.light,
      surface: AppPalette.paper0,
    ),
    appBarTheme: const AppBarTheme(backgroundColor: AppPalette.paper1),
  );
}
