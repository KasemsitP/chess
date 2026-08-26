import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';

class RatingChip extends StatelessWidget {
  final String label;
  final int rating;

  const RatingChip({super.key, required this.label, required this.rating});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceRaised,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$label $rating',
        style: TextStyle(
          color: colors.text,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
