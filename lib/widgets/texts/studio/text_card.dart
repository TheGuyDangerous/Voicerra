import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/texts/studio/text_line.dart';

class TextCard extends StatelessWidget {
  final String label;
  final List<SpeechPiece> pieces;
  final VoidCallback? onCopy;

  const TextCard({
    super.key,
    required this.label,
    required this.pieces,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isFirst = onCopy != null;
    final color = isFirst ? colors.onPrimaryContainer : colors.onSurface;

    return StudioCard(
      color: isFirst ? colors.primaryContainer : null,
      padding: EdgeInsets.fromLTRB(20, isFirst ? 8 : 20, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isFirst)
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.titleSmall?.copyWith(color: color),
                  ),
                ),
                IconButton(
                  onPressed: onCopy,
                  tooltip: 'Copy text',
                  color: color,
                  icon: const Icon(Iconsax.copy_copy, size: 20),
                ),
              ],
            ),
          SelectionArea(
            child: Column(
              children: [
                for (final piece in pieces)
                  TextLine(piece: piece, color: color),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
