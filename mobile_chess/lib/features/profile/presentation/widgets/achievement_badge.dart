import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class AchievementBadge extends StatelessWidget {
  final IconData? icon;
  final String label;

  const AchievementBadge({super.key, this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppPalette.surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppPalette.lineColor),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon ?? Icons.add, color: AppPalette.accentColor, size: 18),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppPalette.textColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
