import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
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
    final colors = context.colors;
    final color = isDestructive ? colors.loss : colors.text;

    return Material(
      color: AppPalette.transparentColor,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.line),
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
                Icon(Icons.chevron_right, color: colors.textMuted, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
