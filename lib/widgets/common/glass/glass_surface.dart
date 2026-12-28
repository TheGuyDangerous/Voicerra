import 'package:material_ui/material_ui.dart';

import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/native_part.dart';

class GlassSurface extends StatelessWidget {
  final double? radius;
  final Color? color;
  final Widget child;
  final Widget fallback;

  const GlassSurface({
    super.key,
    required this.child,
    required this.fallback,
    this.radius,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (!LiquidGlass.isAvailable) return fallback;

    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: NativePart(
            type: 'surface',
            look: {'radius': radius, 'color': color?.toARGB32()},
          ),
        ),
        child,
      ],
    );
  }
}
