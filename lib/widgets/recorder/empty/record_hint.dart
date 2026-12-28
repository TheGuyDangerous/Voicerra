import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/empty/hint_arrow_painter.dart';

class RecordHint extends StatelessWidget {
  final Animation<double> motion;

  const RecordHint({super.key, required this.motion});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 10,
      children: [
        Flexible(
          child: Text(
            'Tap here to record',
            textAlign: TextAlign.end,
            style: theme.textTheme.titleMedium,
          ),
        ),
        RepaintBoundary(
          child: CustomPaint(
            size: const Size(66, 44),
            painter: HintArrowPainter(motion, theme.colorScheme.primary),
          ),
        ),
      ],
    );
  }
}
