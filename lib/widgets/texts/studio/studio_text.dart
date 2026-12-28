import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/texts/job_progress.dart';
import 'package:voicerra/widgets/texts/studio/spoken_card.dart';
import 'package:voicerra/widgets/texts/studio/text_card.dart';
import 'package:voicerra/widgets/texts/studio/text_desk.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';

class StudioText extends StatelessWidget {
  static const int _piecesPerCard = 20;

  final String title;
  final Widget button;
  final SavedText text;
  final List<SpeechPiece> pieces;
  final FileTranscriber? job;
  final TextActions actions;

  const StudioText({
    super.key,
    required this.title,
    required this.button,
    required this.text,
    required this.pieces,
    required this.job,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final job = this.job;
    final language = languageOf(text.language);
    final isFound = text.language.isNotEmpty;

    return PageFrame(
      title: title,
      button: button,
      children: [
        SpokenCard(
          name: isFound ? language.name : 'Language not found',
          language: language,
          time: text.createdTime,
          detail: formatLength(text.length),
        ),
        if (job != null) JobProgress(job: job),
        for (int start = 0; start < pieces.length; start += _piecesPerCard)
          TextCard(
            pieces: pieces.skip(start).take(_piecesPerCard).toList(),
            onCopy: start == 0 ? actions.onCopy : null,
          ),
        TextDesk(actions: actions, canDelete: !(job?.isRunning ?? false)),
      ],
    );
  }
}
