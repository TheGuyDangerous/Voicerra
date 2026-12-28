import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

Future<void> openRecordingText(
  BuildContext context,
  RecordingTexts texts,
  Recording recording, {
  ModelDownloads? downloads,
}) async {
  final library = texts.library;
  final saved = library.textOf(recording);
  if (saved != null) return openText(context, saved, library: library.texts);
  if (library.stepOf(recording) != RecordingStep.waiting) {
    if (!await askForSpeechModel(context, downloads)) return;
    if (!context.mounted) return;
    await attempt(
      context,
      () => texts.write(recording),
      onError: 'The text could not be written. Please try again.',
    );
  }
  if (!context.mounted) return;
  final job = texts.isWriting(recording) ? texts.job : null;
  if (job == null) {
    return showMessage(context, 'Its text is written after the others.');
  }
  await openText(context, job.writer.text, library: library.texts, job: job);
}
