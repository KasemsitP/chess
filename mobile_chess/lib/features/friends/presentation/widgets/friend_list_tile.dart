import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

enum FriendStatus { online, inGame, offline }

class FriendListTile extends StatelessWidget {
  final String name;
  final String initial;
  final int rating;
  final FriendStatus status;
  final VoidCallback onChallenge;

  const FriendListTile({
    super.key,
    required this.name,
    required this.initial,
    required this.rating,
    required this.status,
    required this.onChallenge,
  });

  Color get _statusColor {
    switch (status) {
      case FriendStatus.online:
        return AppPalette.winColor;
      case FriendStatus.inGame:
        return AppPalette.warnColor;
      case FriendStatus.offline:
        return AppPalette.textMutedColor;
    }
  }

  String _statusLabel(AppLocalizations l10n) {
    switch (status) {
      case FriendStatus.online:
        return l10n.statusOnline;
      case FriendStatus.inGame:
        return l10n.statusInGame;
      case FriendStatus.offline:
        return l10n.statusOffline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppPalette.surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppPalette.lineColor),
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppPalette.surfaceRaisedColor,
                child: Text(
                  initial,
                  style: const TextStyle(color: AppPalette.textColor, fontWeight: FontWeight.w600),
                ),
              ),
              Positioned(
                right: -1,
                bottom: -1,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _statusColor,
                    border: Border.all(color: AppPalette.surfaceColor, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppPalette.textColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      color: AppPalette.textMutedColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(text: '$rating · '),
                      TextSpan(
                        text: _statusLabel(l10n),
                        style: TextStyle(color: _statusColor, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: AppPalette.transparentColor,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              onTap: onChallenge,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppPalette.lineColor),
                ),
                child: Text(
                  l10n.challenge,
                  style: const TextStyle(
                    color: AppPalette.infoColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
