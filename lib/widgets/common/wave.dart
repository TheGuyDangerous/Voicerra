import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/wave_painter.dart';

class Wave extends StatelessWidget {
  final List<double> levels;
  final List<double> marks;
  final bool hasMarksBelow;
  final double start;
  final double progress;
  final double height;
  final double step;
  final Color? color;
  final Color? restColor;
  final bool isFading;

  const Wave({
    super.key,
    required this.levels,
    this.marks = const [],
    this.hasMarksBelow = false,
    this.start = 0,
    this.progress = 1,
    this.height = 40,
    this.step = 6,
    this.color,
    this.restColor,
    this.isFading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ExcludeSemantics(
      child: CustomPaint(
        size: Size(double.infinity, height),
        painter: WavePainter(
          levels: levels,
          marks: marks,
          hasMarksBelow: hasMarksBelow,
          start: start,
          progress: progress,
          step: step,
          color: color ?? colors.primary,
          restColor: restColor ?? colors.outline,
          isFading: isFading,
        ),
      ),
    );
  }
}
