import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_chess/core/common/cubits/locale/locale_cubit.dart';
import 'package:mobile_chess/core/common/cubits/theme/theme_cubit.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/core/common/widgets/section_label.dart';
import 'package:mobile_chess/features/settings/presentation/widgets/board_theme_option.dart';
import 'package:mobile_chess/features/settings/presentation/widgets/settings_nav_tile.dart';
import 'package:mobile_chess/features/settings/presentation/widgets/settings_segmented_control.dart';
import 'package:mobile_chess/features/settings/presentation/widgets/settings_switch_tile.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

enum _BoardTheme { slate, wood, highContrast }

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  _BoardTheme _boardTheme = _BoardTheme.slate;
  bool _moveSounds = true;
  bool _hapticFeedback = true;

  static const _boardThemeColors = {
    _BoardTheme.slate: (light: AppPalette.slateLight, dark: AppPalette.slateDark),
    _BoardTheme.wood: (light: AppPalette.woodLight, dark: AppPalette.woodDark),
    _BoardTheme.highContrast: (light: AppPalette.contrastLight, dark: AppPalette.contrastDark),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final locale = context.watch<LocaleCubit>().state;
    final themeMode = context.watch<ThemeCubit>().state;

    final boardThemeLabels = {
      _BoardTheme.slate: l10n.boardThemeSlate,
      _BoardTheme.wood: l10n.boardThemeWood,
      _BoardTheme.highContrast: l10n.boardThemeHighContrast,
    };

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Text(
              l10n.settingsTitle,
              style: TextStyle(
                color: colors.text,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionBoardTheme),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final theme in _BoardTheme.values) ...[
                  if (theme != _BoardTheme.values.first) const SizedBox(width: 16),
                  BoardThemeOption(
                    label: boardThemeLabels[theme]!,
                    lightSquare: _boardThemeColors[theme]!.light,
                    darkSquare: _boardThemeColors[theme]!.dark,
                    isSelected: _boardTheme == theme,
                    onTap: () => setState(() => _boardTheme = theme),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionAppearance),
            const SizedBox(height: 12),
            SettingsSegmentedControl<ThemeMode>(
              options: [
                (value: ThemeMode.dark, label: l10n.appearanceDark),
                (value: ThemeMode.light, label: l10n.appearanceLight),
              ],
              selected: themeMode,
              onSelected: (value) => context.read<ThemeCubit>().setThemeMode(value),
            ),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionLanguage),
            const SizedBox(height: 12),
            SettingsSegmentedControl<Locale>(
              options: const [
                (value: Locale('th'), label: 'ไทย'),
                (value: Locale('en'), label: 'English'),
              ],
              selected: locale,
              onSelected: (value) => context.read<LocaleCubit>().setLocale(value),
            ),
            const SizedBox(height: 16),
            SettingsSwitchTile(
              title: l10n.moveSoundsTitle,
              subtitle: l10n.moveSoundsSubtitle,
              value: _moveSounds,
              onChanged: (value) => setState(() => _moveSounds = value),
            ),
            const SizedBox(height: 10),
            SettingsSwitchTile(
              title: l10n.hapticFeedbackTitle,
              subtitle: l10n.hapticFeedbackSubtitle,
              value: _hapticFeedback,
              onChanged: (value) => setState(() => _hapticFeedback = value),
            ),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionAccount),
            const SizedBox(height: 12),
            SettingsNavTile(title: l10n.profileAndUsername, onTap: () {}),
            const SizedBox(height: 10),
            SettingsNavTile(title: l10n.privacy, onTap: () {}),
            const SizedBox(height: 10),
            SettingsNavTile(title: l10n.blockedPlayers, onTap: () {}),
            const SizedBox(height: 10),
            SettingsNavTile(title: l10n.signOut, isDestructive: true, onTap: () {}),
            const SizedBox(height: 24),
            Center(
              child: Text(
                'GAMBIT 0.1.0 · build 240816',
                style: TextStyle(
                  color: colors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
