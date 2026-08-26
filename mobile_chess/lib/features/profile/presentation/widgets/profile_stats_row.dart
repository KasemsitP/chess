import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class ProfileStatsRow extends StatelessWidget {
  final int wins;
  final int draws;
  final int losses;

  const ProfileStatsRow({
    super.key,
    required this.wins,
    required this.draws,
    required this.losses,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;

    return Row(
      children: [
        Expanded(child: _StatTile(value: wins, label: l10n.statWins, color: colors.win)),
        const SizedBox(width: 10),
        Expanded(
          child: _StatTile(value: draws, label: l10n.statDraws, color: colors.info),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatTile(value: losses, label: l10n.statLosses, color: colors.loss),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final int value;
  final String label;
  final Color color;

  const _StatTile({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.line),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold),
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
