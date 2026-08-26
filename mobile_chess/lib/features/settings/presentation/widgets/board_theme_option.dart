import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';

class BoardThemeOption extends StatelessWidget {
  final String label;
  final Color lightSquare;
  final Color darkSquare;
  final bool isSelected;
  final VoidCallback onTap;

  const BoardThemeOption({
    super.key,
    required this.label,
    required this.lightSquare,
    required this.darkSquare,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? colors.accent : colors.line,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: SizedBox(
                width: 64,
                height: 64,
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: Container(color: lightSquare)),
                          Expanded(child: Container(color: darkSquare)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(child: Container(color: darkSquare)),
                          Expanded(child: Container(color: lightSquare)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? colors.accent : colors.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
