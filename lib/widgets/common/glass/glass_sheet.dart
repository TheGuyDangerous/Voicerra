import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/glass/glass_surface.dart';

class GlassSheet extends StatelessWidget {
  static const double _radius = 38;

  final Widget child;

  const GlassSheet({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainer;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: GlassSurface(
        radius: _radius,
        color: color.withValues(alpha: 0.6),
        fallback: child,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_radius),
          child: child,
        ),
      ),
    );
  }
}
