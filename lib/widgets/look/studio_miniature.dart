import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/look/miniature_block.dart';

class StudioMiniature extends StatelessWidget {
  final ColorScheme colors;

  const StudioMiniature({super.key, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        spacing: 4,
        children: [
          Expanded(
            flex: 3,
            child: MiniatureBlock(
              color: colors.primaryContainer,
              dot: colors.onPrimaryContainer,
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              spacing: 4,
              children: [
                for (final color in [colors.primary, colors.onSurface])
                  Expanded(
                    child: MiniatureBlock(
                      color: colors.surfaceContainerHigh,
                      dot: color,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            height: 14,
            decoration: BoxDecoration(
              color: colors.surfaceContainer,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    );
  }
}
