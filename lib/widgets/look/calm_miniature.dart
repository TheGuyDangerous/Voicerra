import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/look/miniature_line.dart';

class CalmMiniature extends StatelessWidget {
  final ColorScheme colors;

  const CalmMiniature({super.key, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MiniatureLine(width: 0.35, height: 12, color: colors.outline),
          const SizedBox(height: 5),
          MiniatureLine(width: 0.75, height: 12, color: colors.primary),
          const SizedBox(height: 12),
          MiniatureLine(width: 0.6, height: 4, color: colors.onSurface),
          const SizedBox(height: 7),
          MiniatureLine(width: 0.5, height: 4, color: colors.onSurface),
          const Spacer(),
          MiniatureLine(width: 1, height: 14, color: colors.surfaceContainer),
        ],
      ),
    );
  }
}
