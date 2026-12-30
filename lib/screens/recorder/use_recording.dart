import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/screens/texts/share_transcript.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/utils/share_file.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/texts/share_sheet.dart';

Future<void> shareRecording(
  BuildContext context,
  RecordingController controller,
) async {
  final recording = controller.recording;
  final pieces = controller.pieces;
  final title = recording.title;

  Future<void> shareAudio() => attempt(
    context,
    () => shareFile(context, recording.file.path, title: title),
    onError: 'The recording could not be shared.',
  );

  if (pieces.isEmpty) return shareAudio();
  await showAppSheet<void>(
    context,
    ShareSheet(
      audioBytes: recording.bytes,
      onAudio: shareAudio,
      onText: (format) => shareTranscript(context, pieces, format, title),
    ),
  );
}

Future<void> readRecording(
  BuildContext context,
  RecordingController controller,
) async {
  controller.player.pause().ignore();
  final words = plainText(controller.pieces);
  await openVoice(context, controller.recording.title, words);
}

Future<void> saveRecordingAsNote(
  BuildContext context,
  RecordingController controller,
  NotesLibrary notes,
) async {
  await attempt(context, () async {
    await notes.save(
      Note.now(
        title: controller.recording.title,
        description: plainText(controller.pieces),
        source: NoteSource.recording,
      ),
    );
    if (context.mounted) showMessage(context, 'The text is saved in Notes.');
  }, onError: 'The note could not be saved.');
}
