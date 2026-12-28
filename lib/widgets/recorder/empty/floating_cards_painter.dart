import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/empty/floating_card.dart';

class FloatingCardsPainter extends CustomPainter {
  static const List<double> _sides = [-1, 1, 0.1];
  static const double _cardsInHeight = 4.4;

  final Animation<double> motion;
  final Color color;
  final Color cardColor;

  FloatingCardsPainter({
    required this.motion,
    required this.color,
    required this.cardColor,
  }) : super(repaint: motion);

  @override
  void paint(Canvas canvas, Size size) {
    final height = size.height / _cardsInHeight;
    final width = min(size.width * 0.84, height * 4);

    for (final (index, side) in _sides.indexed) {
      final way = (motion.value + (index + 0.5) / _sides.length) % 1;
      canvas.save();
      canvas.translate(
        (size.width + side * (size.width - width) * 0.9) / 2,
        size.height - height / 2 - way * (size.height - height),
      );
      canvas.rotate(side * 0.035);
      FloatingCard(
        size: Size(width, height),
        seed: index,
        color: color,
        cardColor: cardColor,
        opacity: min(1, 2.6 * sin(way * pi)),
      ).paint(canvas);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(FloatingCardsPainter oldDelegate) {
    return color != oldDelegate.color || cardColor != oldDelegate.cardColor;
  }
}
