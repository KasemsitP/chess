import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class TrainingTile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const TrainingTile({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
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
                  style: const TextStyle(
                    color: AppPalette.textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppPalette.textMutedColor,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
