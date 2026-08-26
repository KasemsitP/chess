import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

enum GameResult { win, loss, draw }

class RecentGameTile extends StatelessWidget {
  final String opponentName;
  final String opponentInitial;
  final GameResult result;
  final String endReason;
  final String timeControl;
  final String playedAt;
  final int ratingChange;
  final VoidCallback? onTap;

  const RecentGameTile({
    super.key,
    required this.opponentName,
    required this.opponentInitial,
    required this.result,
    required this.endReason,
    required this.timeControl,
    required this.playedAt,
    required this.ratingChange,
    this.onTap,
  });

  Color _resultColor(AppColors colors) {
    switch (result) {
      case GameResult.win:
        return colors.win;
      case GameResult.loss:
        return colors.loss;
      case GameResult.draw:
        return colors.textMuted;
    }
  }

  String get _resultLetter {
    switch (result) {
      case GameResult.win:
        return 'W';
      case GameResult.loss:
        return 'L';
      case GameResult.draw:
        return 'D';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final resultColor = _resultColor(colors);
    final isPositive = ratingChange > 0;
    final changeColor = isPositive ? colors.win : colors.loss;
    final changeText = isPositive ? '+$ratingChange' : '$ratingChange';

    return Material(
      color: AppPalette.transparentColor,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.line),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: resultColor.withValues(alpha: 0.18),
                child: Text(
                  _resultLetter,
                  style: TextStyle(color: resultColor, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      opponentName,
                      style: TextStyle(
                        color: colors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$endReason · $timeControl · $playedAt',
                      style: TextStyle(
                        color: colors.textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                changeText,
                style: TextStyle(
                  color: changeColor,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
