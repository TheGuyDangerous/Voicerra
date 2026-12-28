import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/screens/transcribe/file_transcriber.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/transcribe/recording_picker.dart';

Future<bool> takeRecording(
  BuildContext context, {
  required VoiceController controller,
  required FileTranscriber writer,
  ModelDownloads? downloads,
}) async {
  final recording = await showRecordingPicker(context);
  if (recording == null || !context.mounted) return false;
  if (!await askForSpeechModel(context, downloads)) return false;
  if (!context.mounted) return false;
  await writer.start(recording);
  if (!context.mounted || writer.isStopped) return false;
  if (writer.words.isEmpty) {
    showMessage(context, writer.text);
    return false;
  }
  final title = p.basenameWithoutExtension(recording.path);
  controller.take(SourceText(title, writer.words));
  return true;
}
