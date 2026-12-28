import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/read_to_me_row.dart';
import 'package:voicerra/widgets/texts/calm/text_dock.dart';
import 'package:voicerra/widgets/texts/calm/text_languages.dart';
import 'package:voicerra/widgets/texts/calm/timed_text.dart';
import 'package:voicerra/widgets/texts/job_progress.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';
import 'package:voicerra/widgets/texts/translation_progress.dart';

class CalmText extends StatelessWidget {
  final String name;
  final Widget button;
  final SavedText text;
  final List<SpeechPiece> pieces;
  final FileTranscriber? job;
  final TextTranslation? translation;
  final TextActions actions;

  const CalmText({
    super.key,
    required this.name,
    required this.button,
    required this.text,
    required this.pieces,
    required this.job,
    required this.translation,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final job = this.job;
    final translation = this.translation;
    final isBusy =
        (job?.isRunning ?? false) || (translation?.needsWork ?? false);
    final canRead = pieces.isNotEmpty && !isBusy;
    final when = formatSpokenAt(text.createdTime, DateTime.now());

    return PageFrame(
      title: 'Transcript',
      button: button,
      dock: TextDock(actions: actions, canDelete: !(job?.isRunning ?? false)),
      children: [
        if (name.isNotEmpty) Text(name, style: theme.textTheme.displaySmall),
        Text(
          '$when, ${formatLength(text.length)}',
          style: theme.textTheme.bodyMedium,
        ),
        if (text.language.isNotEmpty || actions.onReadingLanguage != null)
          TextLanguages(
            text: text,
            translation: translation,
            onChange: actions.onReadingLanguage,
          ),
        if (canRead) ReadToMeRow(onTap: actions.onRead),
        const SizedBox(height: 16),
        if (job != null) JobProgress(job: job),
        if (translation != null && translation.needsWork)
          TranslationProgress(
            translation: translation,
            onGoOn: actions.onTranslate,
          ),
        for (final piece in pieces) TimedText(piece: piece),
      ],
    );
  }
}
