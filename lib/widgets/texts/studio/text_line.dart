import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/text_direction.dart';

class TextLine extends StatelessWidget {
  final SpeechPiece piece;
  final Color color;

  const TextLine({super.key, required this.piece, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(right: 12, bottom: 12),
      child: Row(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 5),
            constraints: BoxConstraints(
              minWidth: MediaQuery.textScalerOf(context).scale(34),
            ),
            child: Text(
              formatTime(piece.start),
              style: theme.textTheme.titleSmall?.copyWith(color: color),
            ),
          ),
          Expanded(
            child: Text(
              piece.text,
              textDirection: directionOf(piece.text),
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                height: 1.45,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
