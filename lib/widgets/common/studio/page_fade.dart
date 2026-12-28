import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/native_part.dart';

class PageFade extends StatelessWidget {
  static const double _besideTheBar = 50;
  static const double _fade = 52;

  const PageFade({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surface;
    final barHeight = MediaQuery.paddingOf(context).bottom;

    if (LiquidGlass.isAvailable) {
      final height = max(_fade, barHeight - _besideTheBar);
      return SizedBox(
        height: height,
        child: NativePart(
          type: 'edge',
          look: {
            'color': color.toARGB32(),
            'solid': 1 - _fade / height,
            'isBottom': true,
          },
        ),
      );
    }

    return IgnorePointer(
      child: Container(
        height: barHeight + 24,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0, 0.5],
            colors: [color.withValues(alpha: 0), color],
          ),
        ),
      ),
    );
  }
}
