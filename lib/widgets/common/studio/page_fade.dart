import 'package:material_ui/material_ui.dart';

class PageFade extends StatelessWidget {
  const PageFade({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surface;

    return IgnorePointer(
      child: Container(
        height: MediaQuery.paddingOf(context).bottom + 24,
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
