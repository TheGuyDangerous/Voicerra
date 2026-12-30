import 'dart:math';

import 'package:material_ui/material_ui.dart';

class WavePainter extends CustomPainter {
  static const double _barWidth = 3;

  final List<double> levels;
  final List<double> marks;
  final bool hasMarksBelow;
  final double start;
  final double progress;
  final double step;
  final Color color;
  final Color restColor;
  final bool isFading;

  const WavePainter({
    required this.levels,
    required this.marks,
    required this.hasMarksBelow,
    required this.start,
    required this.progress,
    required this.step,
    required this.color,
    required this.restColor,
    this.isFading = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (levels.isEmpty) return;
    final count = max(size.width ~/ step, 2);
    final distance = (size.width - _barWidth) / (count - 1);
    final space = marks.isEmpty ? 0.0 : 12.0;
    final middle = (size.height + (hasMarksBelow ? -space : space)) / 2;
    final paint = Paint()
      ..strokeWidth = _barWidth
      ..strokeCap = StrokeCap.round;

    for (int bar = 0; bar < count; bar++) {
      final level = levels[bar * levels.length ~/ count];
      final reach = max(level * (size.height - space - _barWidth) / 2, 0.01);
      final x = _barWidth / 2 + bar * distance;
      final place = bar / count;
      final shown = place >= start && place < progress ? color : restColor;
      paint.color = isFading
          ? shown.withValues(alpha: shown.a * _fadeAt(place))
          : shown;
      canvas.drawLine(
        Offset(x, middle - reach),
        Offset(x, middle + reach),
        paint,
      );
    }
    final height = hasMarksBelow ? size.height - 4 : 4.0;
    paint.color = color;
    for (final mark in marks) {
      canvas.drawCircle(Offset(mark * size.width, height), 4, paint);
    }
  }

  double _fadeAt(double place) {
    if (place < 0.2) return 0.15;
    if (place < 0.7) return 0.15 + (place - 0.2) / 0.5 * 0.85;
    if (place < 0.9) return 1 - (place - 0.7) / 0.2 * 0.75;
    return 0.25;
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    return levels != oldDelegate.levels ||
        marks != oldDelegate.marks ||
        start != oldDelegate.start ||
        progress != oldDelegate.progress ||
        color != oldDelegate.color ||
        isFading != oldDelegate.isFading ||
        restColor != oldDelegate.restColor;
  }
}
