import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_editor.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

Future<void> saveRecording(
  BuildContext context,
  RecorderController recorder,
  RecordingTexts texts,
) async {
  final wasRunning = recorder.isRecording;
  await recorder.pause();
  if (!context.mounted) return;
  final title = await showTitleSheet(
    context,
    heading: 'Save Recording',
    label: 'Name the recording',
  );
  if (!context.mounted) return;
  if (title == null) {
    if (!wasRunning) return;
    return attempt(
      context,
      recorder.resume,
      onError: 'The recording could not go on.',
    );
  }
  await attempt(context, () async {
    final recording = await recorder.save(title);
    if (recording == null) return _nameEnded(recorder, texts, title.trim());
    texts.write(recording).ignore();
  }, onError: 'The recording could not be saved.');
  if (!context.mounted) return;
  const message = 'The recording was saved under its date.';
  await recoverRecording(context, recorder, texts, message);
}

Future<void> _nameEnded(
  RecorderController recorder,
  RecordingTexts texts,
  String title,
) async {
  final ended = recorder.ended;
  if (ended == null || title.isEmpty) return;
  await RecordingEditor(texts).rename(ended, title);
}

Future<void> discardRecording(
  BuildContext context,
  RecorderController recorder,
) async {
  const question = 'Discard this recording ?';
  if (!await confirmDelete(context, question: question)) return;
  if (!context.mounted) return;
  await attempt(
    context,
    recorder.cancel,
    onError: 'The recording could not be discarded.',
  );
}

Future<void> recoverRecording(
  BuildContext context,
  RecorderController recorder,
  RecordingTexts texts,
  String message,
) async {
  await attempt(context, () async {
    final recording = await recorder.recoverDraft();
    if (recording == null) return;
    if (context.mounted) showMessage(context, message);
    texts.write(recording).ignore();
  }, onError: 'Saving failed. The recording is kept for the next try.');
}
