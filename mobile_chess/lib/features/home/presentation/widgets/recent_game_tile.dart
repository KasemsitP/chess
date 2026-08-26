import 'package:flutter/material.dart';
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

  Color get _resultColor {
    switch (result) {
      case GameResult.win:
        return AppPalette.winColor;
      case GameResult.loss:
        return AppPalette.lossColor;
      case GameResult.draw:
        return AppPalette.textMutedColor;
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
    final isPositive = ratingChange > 0;
    final changeColor = isPositive ? AppPalette.winColor : AppPalette.lossColor;
    final changeText = isPositive ? '+$ratingChange' : '$ratingChange';

    return Material(
      color: AppPalette.transparentColor,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppPalette.surfaceColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppPalette.lineColor),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: _resultColor.withValues(alpha: 0.18),
                child: Text(
                  _resultLetter,
                  style: TextStyle(color: _resultColor, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      opponentName,
                      style: const TextStyle(
                        color: AppPalette.textColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$endReason · $timeControl · $playedAt',
                      style: const TextStyle(
                        color: AppPalette.textMutedColor,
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
