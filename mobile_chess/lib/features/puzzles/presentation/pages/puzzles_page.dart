import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/core/common/widgets/mini_chess_board.dart';
import 'package:mobile_chess/core/common/widgets/secondary_action_button.dart';
import 'package:mobile_chess/core/common/widgets/section_label.dart';
import 'package:mobile_chess/features/puzzles/presentation/widgets/start_puzzle_button.dart';
import 'package:mobile_chess/features/puzzles/presentation/widgets/training_tile.dart';
import 'package:mobile_chess/l10n/generated/app_localizations.dart';

class PuzzlesPage extends StatefulWidget {
  const PuzzlesPage({super.key});

  @override
  State<PuzzlesPage> createState() => _PuzzlesPageState();
}

class _PuzzlesPageState extends State<PuzzlesPage> {
  bool _puzzleStarted = false;

  static const _dailyPuzzlePieces = [
    ChessBoardPiece(square: 'h8', type: ChessPieceType.king, isWhite: false),
    ChessBoardPiece(square: 'f7', type: ChessPieceType.pawn, isWhite: true),
    ChessBoardPiece(square: 'g7', type: ChessPieceType.pawn, isWhite: false),
    ChessBoardPiece(square: 'h7', type: ChessPieceType.pawn, isWhite: false),
    ChessBoardPiece(square: 'a1', type: ChessPieceType.rook, isWhite: true),
    ChessBoardPiece(square: 'g1', type: ChessPieceType.king, isWhite: true),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final trainingItems = [
      l10n.trainingEndgameDrills(12),
      l10n.trainingOpeningTrainer('Sicilian'),
      l10n.trainingTacticsRush(3),
    ];

    return Scaffold(
      backgroundColor: AppPalette.backgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Text(
              l10n.dailyPuzzle,
              style: const TextStyle(
                color: AppPalette.textColor,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.puzzleRatingStreak(1926, 14),
              style: const TextStyle(
                color: AppPalette.textMutedColor,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            if (!_puzzleStarted)
              StartPuzzleButton(
                label: l10n.startTodaysPuzzle,
                onTap: () => setState(() => _puzzleStarted = true),
              )
            else ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppPalette.surfaceColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppPalette.lineColor),
                ),
                child: const MiniChessBoard(pieces: _dailyPuzzlePieces),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppPalette.surfaceRaisedColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  l10n.puzzleStatusMateIn(1),
                  style: const TextStyle(
                    color: AppPalette.textColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: SecondaryActionButton(
                      label: l10n.reset,
                      onTap: () => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StartPuzzleButton(label: l10n.hint, onTap: () {}),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            SectionLabel(l10n.sectionTraining),
            const SizedBox(height: 10),
            for (var i = 0; i < trainingItems.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              TrainingTile(title: trainingItems[i], onTap: () {}),
            ],
          ],
        ),
      ),
    );
  }
}
