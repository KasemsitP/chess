import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class HomeHeader extends StatelessWidget {
  final String greeting;
  final String name;
  final int rating;
  final String avatarLetter;
  final VoidCallback? onAvatarTap;

  const HomeHeader({
    super.key,
    required this.greeting,
    required this.name,
    required this.rating,
    required this.avatarLetter,
    this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: const TextStyle(
                  color: AppPalette.accentColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                name,
                style: const TextStyle(
                  color: AppPalette.textColor,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppPalette.accentColor),
          ),
          child: Text(
            '$rating',
            style: const TextStyle(
              color: AppPalette.accentColor,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onAvatarTap,
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppPalette.surfaceRaisedColor,
            child: Text(
              avatarLetter,
              style: const TextStyle(
                color: AppPalette.textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
