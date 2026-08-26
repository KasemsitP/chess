import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/core/common/widgets/section_label.dart';
import 'package:mobile_chess/features/friends/presentation/widgets/friend_challenge_card.dart';
import 'package:mobile_chess/features/friends/presentation/widgets/friend_list_tile.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendEntry {
  final String name;
  final String initial;
  final int rating;
  final FriendStatus status;

  const _FriendEntry({
    required this.name,
    required this.initial,
    required this.rating,
    required this.status,
  });
}

class _FriendsPageState extends State<FriendsPage> {
  bool _hasIncomingChallenge = true;

  static const _friends = [
    _FriendEntry(name: 'M. Aroon', initial: 'M', rating: 1804, status: FriendStatus.online),
    _FriendEntry(name: 'Nara P.', initial: 'N', rating: 1798, status: FriendStatus.inGame),
    _FriendEntry(name: 'silent_rook', initial: 's', rating: 1912, status: FriendStatus.online),
    _FriendEntry(name: 'J. Chandra', initial: 'J', rating: 1755, status: FriendStatus.offline),
    _FriendEntry(name: 'kraiwit_88', initial: 'k', rating: 1861, status: FriendStatus.offline),
  ];

  int get _onlineCount => _friends.where((f) => f.status != FriendStatus.offline).length;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppPalette.backgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Text(
              l10n.friendsTitle,
              style: const TextStyle(
                color: AppPalette.textColor,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.onlineNow(_onlineCount),
              style: const TextStyle(
                color: AppPalette.infoColor,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 18),
            if (_hasIncomingChallenge) ...[
              FriendChallengeCard(
                challengerName: 'silent_rook',
                details: 'Blitz 5+0 · rated · 1912',
                onAccept: () => setState(() => _hasIncomingChallenge = false),
                onDecline: () => setState(() => _hasIncomingChallenge = false),
              ),
              const SizedBox(height: 20),
            ],
            SectionLabel(l10n.sectionAllFriends),
            const SizedBox(height: 10),
            for (var i = 0; i < _friends.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              FriendListTile(
                name: _friends[i].name,
                initial: _friends[i].initial,
                rating: _friends[i].rating,
                status: _friends[i].status,
                onChallenge: () {},
              ),
            ],
          ],
        ),
      ),
    );
  }
}
