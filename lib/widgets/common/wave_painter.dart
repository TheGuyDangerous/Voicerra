import 'dart:math';

import 'package:material_ui/material_ui.dart';

class WavePainter extends CustomPainter {
  static const double _barWidth = 3;

  final List<double> levels;
  final List<double> marks;
  final double progress;
  final double step;
  final Color color;
  final Color restColor;

  const WavePainter({
    required this.levels,
    required this.marks,
    required this.progress,
    required this.step,
    required this.color,
    required this.restColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (levels.isEmpty) return;
    final count = max(size.width ~/ step, 2);
    final distance = (size.width - _barWidth) / (count - 1);
    final top = marks.isEmpty ? 0.0 : 12.0;
    final middle = (top + size.height) / 2;
    final paint = Paint()
      ..strokeWidth = _barWidth
      ..strokeCap = StrokeCap.round;

    for (int bar = 0; bar < count; bar++) {
      final level = levels[bar * levels.length ~/ count];
      final reach = max(level * (size.height - top - _barWidth) / 2, 0.01);
      final x = _barWidth / 2 + bar * distance;
      paint.color = bar / count < progress ? color : restColor;
      canvas.drawLine(
        Offset(x, middle - reach),
        Offset(x, middle + reach),
        paint,
      );
    }
    paint.color = color;
    for (final mark in marks) {
      canvas.drawCircle(Offset(mark * size.width, 4), 4, paint);
    }
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    return levels != oldDelegate.levels ||
        marks != oldDelegate.marks ||
        progress != oldDelegate.progress ||
        color != oldDelegate.color ||
        restColor != oldDelegate.restColor;
  }
}
