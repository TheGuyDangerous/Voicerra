import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/read_to_me_row.dart';
import 'package:voicerra/widgets/texts/job_progress.dart';
import 'package:voicerra/widgets/texts/studio/spoken_card.dart';
import 'package:voicerra/widgets/texts/studio/text_card.dart';
import 'package:voicerra/widgets/texts/studio/text_desk.dart';
import 'package:voicerra/widgets/texts/studio/text_switch.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';
import 'package:voicerra/widgets/texts/translation_progress.dart';

class StudioText extends StatelessWidget {
  static const int _piecesPerCard = 20;

  final String name;
  final Widget button;
  final SavedText text;
  final List<SpeechPiece> pieces;
  final FileTranscriber? job;
  final TextTranslation? translation;
  final TextActions actions;

  const StudioText({
    super.key,
    required this.name,
    required this.button,
    required this.text,
    required this.pieces,
    required this.job,
    required this.translation,
    required this.actions,
  });

  bool get _isShown => translation?.isShown ?? false;

  String get _label {
    if (_isShown) return 'In ${translation!.language!.name}';
    final when = formatSpokenAt(text.createdTime, DateTime.now());
    return 'As spoken, $when, ${formatLength(text.length)}';
  }

  @override
  Widget build(BuildContext context) {
    final job = this.job;
    final translation = this.translation;
    final isBusy =
        (job?.isRunning ?? false) || (translation?.needsWork ?? false);
    final canRead = pieces.isNotEmpty && !isBusy;

    return PageFrame(
      title: 'Transcript',
      button: button,
      children: [
        if (name.isNotEmpty)
          Text(name, style: Theme.of(context).textTheme.headlineMedium),
        SpokenCard(
          text: text,
          reading: _isShown ? translation?.language : null,
          onReadingLanguage: actions.onReadingLanguage,
        ),
        if (translation?.language != null)
          TextSwitch(text: text, translation: translation!),
        if (job != null) JobProgress(job: job),
        if (translation != null && translation.needsWork)
          TranslationProgress(
            translation: translation,
            onGoOn: actions.onTranslate,
          ),
        for (int start = 0; start < pieces.length; start += _piecesPerCard)
          TextCard(
            label: _label,
            pieces: pieces.skip(start).take(_piecesPerCard).toList(),
            onCopy: start == 0 ? actions.onCopy : null,
          ),
        if (canRead) ReadToMeRow(onTap: actions.onRead),
        TextDesk(actions: actions, canDelete: !(job?.isRunning ?? false)),
      ],
    );
  }
}
