import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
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

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppPalette.surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppPalette.lineColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Stat(value: '$rating', label: ratingLabel, valueColor: AppPalette.accentColor),
              _divider(),
              _Stat(value: '${winRate.toStringAsFixed(0)}%', label: l10n.statsWinRate),
              _divider(),
              _Stat(value: '$streak', label: l10n.statsStreak),
            ],
          ),
          const SizedBox(height: 16),
          _WinLossBar(wins: wins, draws: draws, losses: losses),
          const SizedBox(height: 10),
          Text(
            l10n.statsSummary(wins, draws, losses, _totalGames),
            style: const TextStyle(
              color: AppPalette.textMutedColor,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 34,
        margin: const EdgeInsets.symmetric(horizontal: 14),
        color: AppPalette.lineColor,
      );
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;

  const _Stat({required this.value, required this.label, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? AppPalette.textColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: AppPalette.textMutedColor,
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
    final hasGames = wins + draws + losses > 0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 8,
        child: hasGames
            ? Row(
                children: [
                  Expanded(flex: wins, child: Container(color: AppPalette.winColor)),
                  Expanded(flex: draws, child: Container(color: AppPalette.textMutedColor)),
                  Expanded(flex: losses, child: Container(color: AppPalette.lossColor)),
                ],
              )
            : Container(color: AppPalette.lineColor),
      ),
    );
  }
}
