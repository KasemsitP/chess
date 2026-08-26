import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class AppNavagationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppNavagationBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final items = [
      (label: l10n.navPlay, activeIcon: Icons.extension, inactiveIcon: Icons.extension_outlined),
      (
        label: l10n.navPuzzles,
        activeIcon: Icons.auto_awesome,
        inactiveIcon: Icons.auto_awesome_outlined,
      ),
      (label: l10n.navFriends, activeIcon: Icons.groups, inactiveIcon: Icons.groups_outlined),
      (label: l10n.navProfile, activeIcon: Icons.person, inactiveIcon: Icons.person_outline),
      (
        label: l10n.navSettings,
        activeIcon: Icons.settings,
        inactiveIcon: Icons.settings_outlined,
      ),
    ];

    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: colors.navBar,
      //  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: colors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var index = 0; index < items.length; index++)
            _navItem(
              index: index,
              label: items[index].label,
              activeIcon: items[index].activeIcon,
              inactiveIcon: items[index].inactiveIcon,
              colors: colors,
            ),
        ],
      ),
    );
  }

  Widget _navItem({
    required int index,
    required String label,
    required IconData activeIcon,
    required IconData inactiveIcon,
    required AppColors colors,
  }) {
    final isSelected = currentIndex == index;
    final color = isSelected ? colors.accent : colors.textMuted;

    return InkWell(
      onTap: () => onTap(index),
      customBorder: const StadiumBorder(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : inactiveIcon,
              color: color,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
