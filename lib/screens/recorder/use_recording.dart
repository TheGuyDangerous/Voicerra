import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/utils/share_file.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/recording/share_sheet.dart';

Future<void> shareRecording(
  BuildContext context,
  RecordingController controller,
) async {
  final recording = controller.recording;
  final hasText = controller.pieces.isNotEmpty;
  final sharesAudio = hasText
      ? await showAppSheet<bool>(context, ShareSheet(recording: recording))
      : true;
  if (sharesAudio == null || !context.mounted) return;
  await attempt(
    context,
    () => sharesAudio
        ? shareFile(context, recording.file.path, title: recording.title)
        : shareText(
            context,
            plainText(controller.pieces),
            title: recording.title,
          ),
    onError: 'The recording could not be shared.',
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
