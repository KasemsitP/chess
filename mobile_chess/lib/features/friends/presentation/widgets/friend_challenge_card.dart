import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class FriendChallengeCard extends StatelessWidget {
  final String challengerName;
  final String details;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const FriendChallengeCard({
    super.key,
    required this.challengerName,
    required this.details,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppPalette.accentSoftColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppPalette.accentColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.challengesYou(challengerName),
                  style: const TextStyle(
                    color: AppPalette.textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  details,
                  style: const TextStyle(
                    color: AppPalette.textMutedColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Material(
            color: AppPalette.accentColor,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: onAccept,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(
                  l10n.accept,
                  style: const TextStyle(
                    color: AppPalette.onAccentColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: AppPalette.transparentColor,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: onDecline,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppPalette.lineColor),
                ),
                child: const Icon(Icons.close, color: AppPalette.textMutedColor, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
