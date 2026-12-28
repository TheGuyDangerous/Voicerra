import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/texts/calm/text_dock.dart';
import 'package:voicerra/widgets/texts/calm/timed_text.dart';
import 'package:voicerra/widgets/texts/job_progress.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';

class CalmText extends StatelessWidget {
  final String title;
  final Widget button;
  final SavedText text;
  final List<SpeechPiece> pieces;
  final FileTranscriber? job;
  final TextActions actions;

  const CalmText({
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
    final theme = Theme.of(context);
    final job = this.job;
    final when = formatSpokenAt(text.createdTime, DateTime.now());

    return PageFrame(
      title: title,
      button: button,
      dock: TextDock(actions: actions, canDelete: !(job?.isRunning ?? false)),
      children: [
        Text(
          '$when, ${formatLength(text.length)}',
          style: theme.textTheme.bodyMedium,
        ),
        if (text.language.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              languageOf(text.language).name,
              style: theme.textTheme.displaySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        const SizedBox(height: 16),
        if (job != null) JobProgress(job: job),
        for (final piece in pieces) TimedText(piece: piece),
      ],
    );
  }
}
