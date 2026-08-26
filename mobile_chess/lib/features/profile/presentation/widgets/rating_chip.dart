import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class RatingChip extends StatelessWidget {
  final String label;
  final int rating;

  const RatingChip({super.key, required this.label, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppPalette.surfaceRaisedColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$label $rating',
        style: const TextStyle(
          color: AppPalette.textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
