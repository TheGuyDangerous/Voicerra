import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/text_direction.dart';

class TimedText extends StatelessWidget {
  final SpeechPiece piece;

  const TimedText({super.key, required this.piece});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          Text(formatTime(piece.start), style: theme.textTheme.bodySmall),
          SelectableText(
            piece.text,
            textDirection: directionOf(piece.text),
            style: theme.textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
