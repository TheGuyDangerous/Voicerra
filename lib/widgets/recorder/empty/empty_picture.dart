import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/empty/floating_cards_painter.dart';

class EmptyPicture extends StatelessWidget {
  final Animation<double> motion;
  final Color color;
  final Color cardColor;

  const EmptyPicture({
    super.key,
    required this.motion,
    required this.color,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 170),
        child: CustomPaint(
          painter: FloatingCardsPainter(
            motion: motion,
            color: color,
            cardColor: cardColor,
          ),
        ),
      ),
    );
  }
}
