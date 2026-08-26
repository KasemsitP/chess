import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class StatsCard extends StatelessWidget {
  final int rating;
  final String ratingLabel;
  final double winRate;
  final int streak;
  final int wins;
  final int draws;
  final int losses;

  const StatsCard({
    super.key,
    required this.rating,
    required this.ratingLabel,
    required this.winRate,
    required this.streak,
    required this.wins,
    required this.draws,
    required this.losses,
  });

  int get _totalGames => wins + draws + losses;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Stat(value: '$rating', label: ratingLabel, valueColor: colors.accent),
              _divider(colors.line),
              _Stat(value: '${winRate.toStringAsFixed(0)}%', label: l10n.statsWinRate),
              _divider(colors.line),
              _Stat(value: '$streak', label: l10n.statsStreak),
            ],
          ),
          const SizedBox(height: 16),
          _WinLossBar(wins: wins, draws: draws, losses: losses),
          const SizedBox(height: 10),
          Text(
            l10n.statsSummary(wins, draws, losses, _totalGames),
            style: TextStyle(
              color: colors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider(Color color) => Container(
        width: 1,
        height: 34,
        margin: const EdgeInsets.symmetric(horizontal: 14),
        color: color,
      );
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;

  const _Stat({required this.value, required this.label, this.valueColor});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? colors.text,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: colors.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _WinLossBar extends StatelessWidget {
  final int wins;
  final int draws;
  final int losses;

  const _WinLossBar({required this.wins, required this.draws, required this.losses});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hasGames = wins + draws + losses > 0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 8,
        child: hasGames
            ? Row(
                children: [
                  Expanded(flex: wins, child: Container(color: colors.win)),
                  Expanded(flex: draws, child: Container(color: colors.textMuted)),
                  Expanded(flex: losses, child: Container(color: colors.loss)),
                ],
              )
            : Container(color: colors.line),
      ),
    );
  }
}
