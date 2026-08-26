import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class AppColors {
  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color line;
  final Color text;
  final Color textMuted;
  final Color accent;
  final Color accentSoft;
  final Color onAccent;
  final Color win;
  final Color loss;
  final Color warn;
  final Color info;
  final Color scrim;
  final Color navBar;

  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.line,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.accentSoft,
    required this.onAccent,
    required this.win,
    required this.loss,
    required this.warn,
    required this.info,
    required this.scrim,
    required this.navBar,
  });

  static const dark = AppColors(
    background: AppPalette.ink1,
    surface: AppPalette.ink2,
    surfaceRaised: AppPalette.ink3,
    line: AppPalette.ink4,
    text: AppPalette.ink9,
    textMuted: AppPalette.ink7,
    accent: AppPalette.brass2,
    accentSoft: AppPalette.accentSoftColor,
    onAccent: AppPalette.ink1,
    win: AppPalette.winColor,
    loss: AppPalette.lossColor,
    warn: AppPalette.warnColor,
    info: AppPalette.infoColor,
    scrim: AppPalette.scrimColor,
    navBar: AppPalette.contrastDark,
  );

  static const light = AppColors(
    background: AppPalette.paper1,
    surface: AppPalette.paper0,
    surfaceRaised: AppPalette.paper2,
    line: AppPalette.paper3,
    text: AppPalette.ink1,
    textMuted: AppPalette.ink6,
    accent: AppPalette.brass2,
    accentSoft: AppPalette.accentSoftColor,
    onAccent: AppPalette.ink1,
    win: AppPalette.winColor,
    loss: AppPalette.lossColor,
    warn: AppPalette.warnColor,
    info: AppPalette.infoColor,
    scrim: AppPalette.scrimColor,
    navBar: AppPalette.paper2,
  );
}

extension AppColorsX on BuildContext {
  AppColors get colors =>
      Theme.of(this).brightness == Brightness.dark ? AppColors.dark : AppColors.light;
}
