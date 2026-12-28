import 'dart:math';

import 'package:material_ui/material_ui.dart';

class FloatingCard {
  static const double _step = 7;

  final Size size;
  final int seed;
  final Color color;
  final Color cardColor;
  final double opacity;

  const FloatingCard({
    required this.size,
    required this.seed,
    required this.color,
    required this.cardColor,
    required this.opacity,
  });

  void paint(Canvas canvas) {
    final box = Offset(-size.width / 2, -size.height / 2) & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(box, const Radius.circular(20)),
      Paint()..color = cardColor.withValues(alpha: cardColor.a * opacity),
    );
    _paintTitle(canvas, box);
    _paintWave(canvas, box);
  }

  void _paintTitle(Canvas canvas, Rect box) {
    final start = box.topLeft + Offset(24, size.height * 0.23);
    canvas.drawLine(
      start,
      start + Offset(size.width * (0.28 + 0.08 * seed), 0),
      Paint()
        ..strokeWidth = size.height * 0.07
        ..strokeCap = StrokeCap.round
        ..color = color.withValues(alpha: 0.35 * opacity),
    );
  }

  void _paintWave(Canvas canvas, Rect box) {
    final middle = box.top + size.height * 0.63;
    final paint = Paint()
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = color.withValues(alpha: opacity);

    for (double x = 24; x < size.width - 22; x += _step) {
      final voice = sin(x * 0.67 + seed * 2) * sin(x * 0.047 + seed);
      final reach = 1 + voice.abs() * size.height * 0.23;
      canvas.drawLine(
        Offset(box.left + x, middle - reach),
        Offset(box.left + x, middle + reach),
        paint,
      );
    }
  }
}
