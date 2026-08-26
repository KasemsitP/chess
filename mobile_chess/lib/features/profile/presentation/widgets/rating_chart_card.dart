import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';

class RatingChartCard extends StatelessWidget {
  final String title;
  final int change;
  final List<double> points;
  final List<String> monthLabels;

  const RatingChartCard({
    super.key,
    required this.title,
    required this.change,
    required this.points,
    required this.monthLabels,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = change >= 0;
    final changeColor = isPositive ? AppPalette.winColor : AppPalette.lossColor;
    final changeText = isPositive ? '+$change' : '$change';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppPalette.surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppPalette.lineColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppPalette.textMutedColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                changeText,
                style: TextStyle(
                  color: changeColor,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 110,
            width: double.infinity,
            child: CustomPaint(
              painter: _RatingLinePainter(points: points),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final label in monthLabels)
                Text(
                  label,
                  style: const TextStyle(
                    color: AppPalette.textMutedColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RatingLinePainter extends CustomPainter {
  final List<double> points;

  _RatingLinePainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final minValue = points.reduce((a, b) => a < b ? a : b);
    final maxValue = points.reduce((a, b) => a > b ? a : b);
    final range = (maxValue - minValue) == 0 ? 1 : maxValue - minValue;

    Offset offsetFor(int index) {
      final x = size.width * index / (points.length - 1);
      final normalized = (points[index] - minValue) / range;
      final y = size.height - (normalized * size.height);
      return Offset(x, y);
    }

    final linePath = Path()..moveTo(offsetFor(0).dx, offsetFor(0).dy);
    for (var i = 1; i < points.length; i++) {
      final point = offsetFor(i);
      linePath.lineTo(point.dx, point.dy);
    }

    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppPalette.accentColor.withValues(alpha: 0.35),
            AppPalette.accentColor.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    canvas.drawPath(
      linePath,
      Paint()
        ..color = AppPalette.accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );

    final lastPoint = offsetFor(points.length - 1);
    canvas.drawCircle(lastPoint, 4, Paint()..color = AppPalette.accentColor);
  }

  @override
  bool shouldRepaint(covariant _RatingLinePainter oldDelegate) => oldDelegate.points != points;
}
