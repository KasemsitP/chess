import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/core/common/widgets/mini_chess_board.dart';
import 'package:mobile_chess/core/common/widgets/section_label.dart';
import 'package:mobile_chess/features/profile/presentation/widgets/achievement_badge.dart';
import 'package:mobile_chess/features/profile/presentation/widgets/last_position_card.dart';
import 'package:mobile_chess/features/profile/presentation/widgets/profile_header.dart';
import 'package:mobile_chess/features/profile/presentation/widgets/profile_stats_row.dart';
import 'package:mobile_chess/features/profile/presentation/widgets/rating_chart_card.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const _ratingHistory = [1698.0, 1712.0, 1705.0, 1740.0, 1770.0, 1758.0, 1802.0, 1842.0];

  static const _lastPositionPieces = [
    ChessBoardPiece(square: 'e8', type: ChessPieceType.king, isWhite: false),
    ChessBoardPiece(square: 'd8', type: ChessPieceType.queen, isWhite: false),
    ChessBoardPiece(square: 'a8', type: ChessPieceType.rook, isWhite: false),
    ChessBoardPiece(square: 'h8', type: ChessPieceType.rook, isWhite: false),
    ChessBoardPiece(square: 'f7', type: ChessPieceType.pawn, isWhite: false),
    ChessBoardPiece(square: 'g7', type: ChessPieceType.pawn, isWhite: false),
    ChessBoardPiece(square: 'h7', type: ChessPieceType.pawn, isWhite: false),
    ChessBoardPiece(square: 'h5', type: ChessPieceType.queen, isWhite: true),
    ChessBoardPiece(square: 'g1', type: ChessPieceType.king, isWhite: true),
    ChessBoardPiece(square: 'f2', type: ChessPieceType.pawn, isWhite: true),
    ChessBoardPiece(square: 'g2', type: ChessPieceType.pawn, isWhite: true),
    ChessBoardPiece(square: 'h2', type: ChessPieceType.pawn, isWhite: true),
  ];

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
            const ProfileHeader(
              avatarLetter: 'P',
              name: 'Pat W.',
              handle: '@patw · Bangkok · joined 2024',
              ratings: {'Blitz': 1842, 'Rapid': 1795, 'Bullet': 1710},
            ),
            const SizedBox(height: 20),
            RatingChartCard(
              title: l10n.ratingChartTitle(90),
              change: 144,
              points: _ratingHistory,
              monthLabels: [l10n.monthMay, l10n.monthJun, l10n.monthJul, l10n.monthAug],
            ),
            const SizedBox(height: 16),
            const ProfileStatsRow(wins: 116, draws: 24, losses: 60),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionAchievements),
            const SizedBox(height: 10),
            Row(
              children: [
                const Expanded(
                  child: AchievementBadge(icon: Icons.military_tech, label: 'Endgame Hand'),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: AchievementBadge(icon: Icons.emoji_events, label: 'Knight Owl'),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: AchievementBadge(icon: Icons.diamond, label: '200 Games'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: AchievementBadge(icon: Icons.add, label: l10n.moreCount(4)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionLastPosition),
            const SizedBox(height: 10),
            LastPositionCard(
              pieces: _lastPositionPieces,
              opponentName: 'M. Aroon',
              summary: l10n.wonByCheckmateOnMove(5),
              onOpenReplay: () {},
            ),
          ],
        ),
      ),
    );
  }
}
