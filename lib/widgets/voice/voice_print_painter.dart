import 'dart:math';

import 'package:material_ui/material_ui.dart';

class VoicePrintPainter extends CustomPainter {
  final List<double> levels;
  final Color background;
  final Color color;

  const VoicePrintPainter({
    required this.levels,
    required this.background,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width / 2;
    final middle = Offset(radius, radius);
    canvas.drawCircle(middle, radius, Paint()..color = background);
    final paint = Paint()
      ..color = color
      ..strokeWidth = radius * 0.09
      ..strokeCap = StrokeCap.round;

    for (int index = 0; index < levels.length; index++) {
      final angle = 2 * pi * index / levels.length - pi / 2;
      final direction = Offset(cos(angle), sin(angle));
      canvas.drawLine(
        middle + direction * radius * 0.36,
        middle + direction * radius * (0.38 + 0.42 * levels[index]),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(VoicePrintPainter oldDelegate) {
    return levels != oldDelegate.levels ||
        background != oldDelegate.background ||
        color != oldDelegate.color;
  }
}
