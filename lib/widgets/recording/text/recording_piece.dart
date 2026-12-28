import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/utils/piece_times.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/recording/text/calm_piece.dart';
import 'package:voicerra/widgets/recording/text/studio_piece.dart';
import 'package:voicerra/widgets/recording/text/tapped_text.dart';

class RecordingPiece extends StatelessWidget {
  final RecordingController controller;
  final int index;

  const RecordingPiece({
    super.key,
    required this.controller,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final player = controller.player;
    final pieces = controller.pieces;
    final piece = pieces[index];
    final hasMark = controller.recording.marks.any(
      (mark) => pieceAt(pieces, mark) == index,
    );

    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => player.jumpTo(piece.start),
        child: ListenableBuilder(
          listenable: player,
          builder: (context, _) {
            final spoken = pieceAt(pieces, player.position);
            final isStarted = player.position > Duration.zero;
            final words = TappedText(
              text: piece.text,
              onTap: (letter) => player.jumpTo(timeOfLetter(piece, letter)),
            );
            return ByLook(
              calm: CalmPiece(
                start: piece.start,
                words: words,
                hasMark: hasMark,
                isSpoken: isStarted && index == spoken,
                isNext: isStarted && index > spoken,
              ),
              studio: StudioPiece(
                start: piece.start,
                words: words,
                hasMark: hasMark,
                isSpoken: isStarted && index == spoken,
              ),
            );
          },
        ),
      ),
    );
  }
}
