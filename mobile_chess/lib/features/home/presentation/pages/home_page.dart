import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/core/common/widgets/secondary_action_button.dart';
import 'package:mobile_chess/core/common/widgets/section_label.dart';
import 'package:mobile_chess/features/home/presentation/widgets/arena_event_card.dart';
import 'package:mobile_chess/features/home/presentation/widgets/home_header.dart';
import 'package:mobile_chess/features/home/presentation/widgets/quick_match_button.dart';
import 'package:mobile_chess/features/home/presentation/widgets/recent_game_tile.dart';
import 'package:mobile_chess/features/home/presentation/widgets/stats_card.dart';
import 'package:mobile_chess/features/home/presentation/widgets/time_control_selector.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedTimeControl = 'Blitz 5+0';

  static const _timeControls = ['Bullet 1+0', 'Blitz 3+2', 'Blitz 5+0', 'Rapid 10+0'];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            HomeHeader(
              greeting: l10n.greetingEvening,
              name: 'Pat W.',
              rating: 1842,
              avatarLetter: 'P',
            ),
            const SizedBox(height: 20),
            StatsCard(
              rating: 1842,
              ratingLabel: 'Blitz',
              winRate: 58,
              streak: 12,
              wins: 116,
              draws: 24,
              losses: 60,
            ),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionTimeControl),
            const SizedBox(height: 10),
            TimeControlSelector(
              options: _timeControls,
              selected: _selectedTimeControl,
              onSelected: (value) => setState(() => _selectedTimeControl = value),
            ),
            const SizedBox(height: 18),
            QuickMatchButton(
              timeControl: _selectedTimeControl,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: SecondaryActionButton(label: l10n.challengeAFriend, onTap: () {}),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SecondaryActionButton(label: l10n.dailyPuzzle, onTap: () {}),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ArenaEventCard(
              title: 'Thursday Blitz Arena',
              subtitle: '3+0 · 90 min · 412 joined',
              countdown: 'in 18:24',
              onTap: () {},
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SectionLabel(l10n.sectionRecentGames),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    l10n.seeAll,
                    style: TextStyle(
                      color: colors.accent,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const RecentGameTile(
              opponentName: 'M. Aroon',
              opponentInitial: 'M',
              result: GameResult.win,
              endReason: 'Checkmate',
              timeControl: '5+0',
              playedAt: '2h ago',
              ratingChange: 8,
            ),
            const SizedBox(height: 10),
            const RecentGameTile(
              opponentName: 'kraiwit_88',
              opponentInitial: 'K',
              result: GameResult.loss,
              endReason: 'Resignation',
              timeControl: '3+0',
              playedAt: 'Yesterday',
              ratingChange: -7,
            ),
            const SizedBox(height: 10),
            const RecentGameTile(
              opponentName: 'Nara P.',
              opponentInitial: 'N',
              result: GameResult.draw,
              endReason: 'Repetition',
              timeControl: '10+0',
              playedAt: 'Yesterday',
              ratingChange: 1,
            ),
          ],
        ),
      ),
    );
  }
}
