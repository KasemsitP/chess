import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class SettingsNavTile extends StatelessWidget {
  final String title;
  final bool isDestructive;
  final VoidCallback onTap;

  const SettingsNavTile({
    super.key,
    required this.title,
    this.isDestructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppPalette.lossColor : AppPalette.textColor;

    return Material(
      color: AppPalette.transparentColor,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: AppPalette.surfaceColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppPalette.lineColor),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
              if (!isDestructive)
                const Icon(Icons.chevron_right, color: AppPalette.textMutedColor, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
