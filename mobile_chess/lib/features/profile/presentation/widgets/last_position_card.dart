import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/core/common/widgets/mini_chess_board.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class LastPositionCard extends StatelessWidget {
  final List<ChessBoardPiece> pieces;
  final String opponentName;
  final String summary;
  final VoidCallback onOpenReplay;

  const LastPositionCard({
    super.key,
    required this.pieces,
    required this.opponentName,
    required this.summary,
    required this.onOpenReplay,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppPalette.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppPalette.lineColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: MiniChessBoard(pieces: pieces, showCoordinates: false),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.vsOpponent(opponentName),
                  style: const TextStyle(
                    color: AppPalette.textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  summary,
                  style: const TextStyle(
                    color: AppPalette.infoColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Material(
                  color: AppPalette.transparentColor,
                  child: InkWell(
                    onTap: onOpenReplay,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppPalette.lineColor),
                      ),
                      child: Text(
                        l10n.openReplay,
                        style: const TextStyle(
                          color: AppPalette.textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
