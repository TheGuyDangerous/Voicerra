import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/voice/voice_print_painter.dart';

class VoicePrint extends StatelessWidget {
  final String id;
  final double size;
  final bool isBright;

  const VoicePrint({
    super.key,
    required this.id,
    this.size = 40,
    this.isBright = false,
  });

  List<double> get _levels {
    final seed = id.codeUnits.fold(
      7,
      (sum, unit) => sum * 31 + unit & 0xFFFFFF,
    );
    final random = Random(seed);
    return List.generate(18, (_) => random.nextDouble());
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: VoicePrintPainter(
            levels: _levels,
            background: isBright
                ? colors.onPrimaryContainer
                : colors.primaryContainer,
            color: isBright
                ? colors.primaryContainer
                : colors.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
