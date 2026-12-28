import 'dart:math';

import 'package:material_ui/material_ui.dart';

class HintArrowPainter extends CustomPainter {
  static const double _buttonMiddle = 33;

  final Animation<double> motion;
  final Color color;

  HintArrowPainter(this.motion, this.color) : super(repaint: motion);

  @override
  void paint(Canvas canvas, Size size) {
    final lift = 3 * sin(motion.value * 8 * pi);
    final x = size.width - _buttonMiddle;
    final y = 2 + lift;
    final bottom = size.height - 12;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(
      Path()
        ..moveTo(2, bottom)
        ..quadraticBezierTo(x, bottom, x, y)
        ..moveTo(x - 8, y + 9)
        ..lineTo(x, y)
        ..lineTo(x + 8, y + 9),
      paint,
    );
  }

  @override
  bool shouldRepaint(HintArrowPainter oldDelegate) =>
      color != oldDelegate.color;
}
