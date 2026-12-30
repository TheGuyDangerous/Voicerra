import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/texts/file_controller.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';
import 'package:voicerra/widgets/texts/audio_file_sheet.dart';

Future<void> openAudioFile(
  BuildContext context,
  HomeScreen home,
  FileController files,
) async {
  if (files.isBusy) {
    return showMessage(context, 'One file is still being written.');
  }
  final file = await chooseAudioFile(context, home.pickAudio);
  if (file == null || !context.mounted) return;
  if (!await askForSpeechModel(context, home.downloads)) return;
  if (!context.mounted || files.isBusy) return;
  final job = files.start(file);
  await openText(context, job.writer.text, home.live, job: job);
}
