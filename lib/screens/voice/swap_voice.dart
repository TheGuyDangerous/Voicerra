import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';
import 'package:voicerra/widgets/voice/recording_picker.dart';

Future<bool> takeRecording(
  BuildContext context, {
  required VoiceController controller,
  ModelDownloads? downloads,
}) async {
  final recording = await showRecordingPicker(context);
  if (recording == null || !context.mounted) return false;
  if (!await askForSpeechModel(context, downloads)) return false;
  if (!context.mounted) return false;
  final writer = controller.writer;
  await writer.start(recording);
  if (!context.mounted || writer.isStopped) return false;
  if (writer.words.isEmpty) {
    showMessage(context, writer.message);
    return false;
  }
  final title = p.basenameWithoutExtension(recording.path);
  controller.text.take(SourceText(title, writer.words));
  return true;
}
