import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class AppNavagationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppNavagationBar({super.key, required this.currentIndex, required this.onTap});

  static const _items = [
    (label: 'Play', activeIcon: Icons.extension, inactiveIcon: Icons.extension_outlined),
    (label: 'Puzzles', activeIcon: Icons.auto_awesome, inactiveIcon: Icons.auto_awesome_outlined),
    (label: 'Friends', activeIcon: Icons.groups, inactiveIcon: Icons.groups_outlined),
    (label: 'Profile', activeIcon: Icons.person, inactiveIcon: Icons.person_outline),
    (label: 'Settings', activeIcon: Icons.settings, inactiveIcon: Icons.settings_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: AppPalette.contrastDark,
      //  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: AppPalette.lineColor)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var index = 0; index < _items.length; index++)
            _navItem(
              index: index,
              label: _items[index].label,
              activeIcon: _items[index].activeIcon,
              inactiveIcon: _items[index].inactiveIcon,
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
  }) {
    final isSelected = currentIndex == index;
    final color = isSelected ? AppPalette.accentColor : AppPalette.textMutedColor;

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
