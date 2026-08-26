import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/features/profile/presentation/widgets/rating_chip.dart';

class ProfileHeader extends StatelessWidget {
  final String avatarLetter;
  final String name;
  final String handle;
  final Map<String, int> ratings;

  const ProfileHeader({
    super.key,
    required this.avatarLetter,
    required this.name,
    required this.handle,
    required this.ratings,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppPalette.surfaceRaisedColor,
              child: Text(
                avatarLetter,
                style: const TextStyle(
                  color: AppPalette.textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppPalette.textColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  handle,
                  style: const TextStyle(
                    color: AppPalette.textMutedColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in ratings.entries)
              RatingChip(label: entry.key, rating: entry.value),
          ],
        ),
      ],
    );
  }
}
