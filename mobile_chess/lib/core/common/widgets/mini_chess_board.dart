import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_colors.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

enum ChessPieceType { king, queen, rook, bishop, knight, pawn }

class ChessBoardPiece {
  final String square;
  final ChessPieceType type;
  final bool isWhite;

  const ChessBoardPiece({required this.square, required this.type, required this.isWhite});

  static const _glyphs = {
    ChessPieceType.king: '♚',
    ChessPieceType.queen: '♛',
    ChessPieceType.rook: '♜',
    ChessPieceType.bishop: '♝',
    ChessPieceType.knight: '♞',
    ChessPieceType.pawn: '♟',
  };

  String get glyph => _glyphs[type]!;
}

class MiniChessBoard extends StatelessWidget {
  final List<ChessBoardPiece> pieces;
  final bool showCoordinates;

  const MiniChessBoard({super.key, required this.pieces, this.showCoordinates = true});

  static const _files = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h'];
  static const _gutterWidth = 14.0;

  ChessBoardPiece? _pieceAt(int file, int rank) {
    final square = '${_files[file]}${rank + 1}';
    for (final piece in pieces) {
      if (piece.square == square) return piece;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final textMuted = context.colors.textMuted;

    return LayoutBuilder(
      builder: (context, constraints) {
        final gutter = showCoordinates ? _gutterWidth : 0.0;
        final boardSize = constraints.maxWidth - gutter;
        final squareSize = boardSize / 8;

        final grid = ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            width: boardSize,
            height: boardSize,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var rank = 7; rank >= 0; rank--)
                  SizedBox(
                    height: squareSize,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var file = 0; file < 8; file++)
                          SizedBox(
                            width: squareSize,
                            height: squareSize,
                            child: _Square(
                              isLight: (file + rank).isEven,
                              piece: _pieceAt(file, rank),
                              fontSize: squareSize * 0.62,
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );

        if (!showCoordinates) return grid;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: gutter,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var rank = 8; rank >= 1; rank--)
                        SizedBox(
                          height: squareSize,
                          child: Center(
                            child: Text(
                              '$rank',
                              style: TextStyle(color: textMuted, fontSize: 10),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                grid,
              ],
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: gutter),
                for (final file in _files)
                  SizedBox(
                    width: squareSize,
                    child: Center(
                      child: Text(
                        file,
                        style: const TextStyle(color: AppPalette.textMutedColor, fontSize: 10),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Square extends StatelessWidget {
  final bool isLight;
  final ChessBoardPiece? piece;
  final double fontSize;

  const _Square({required this.isLight, required this.piece, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isLight ? AppPalette.slateLight : AppPalette.slateDark,
      alignment: Alignment.center,
      child: piece == null
          ? null
          : Text(
              piece!.glyph,
              style: TextStyle(
                fontSize: fontSize,
                color: piece!.isWhite ? AppPalette.contrastLight : AppPalette.contrastDark,
                shadows: [
                  Shadow(
                    color: (piece!.isWhite ? AppPalette.blackColor : AppPalette.whiteColor)
                        .withValues(alpha: 0.35),
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
    );
  }
}
