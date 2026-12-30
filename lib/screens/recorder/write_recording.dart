import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/split/show_panel.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';

Future<void> writeRecording(
  BuildContext context,
  RecordingController controller,
  ModelDownloads? downloads, {
  String? language,
}) async {
  final code = language ?? controller.recording.details.language;
  final isReady = await askForSpeechModel(context, downloads, language: code);
  if (!isReady || !context.mounted) return;
  await attempt(
    context,
    () => controller.texts.write(controller.recording, language: language),
    onError: 'The text could not be written. Please try again.',
  );
}

Future<void> rewriteRecording(
  BuildContext context,
  RecordingController controller,
  ModelDownloads? downloads,
) async {
  final language = await showPanel<SpokenLanguage>(
    context,
    LanguageSheet(
      title: 'Write it again',
      subtitle: 'Choose the language that was spoken.',
      languages: SpeechSettings.instance.languages,
      selected: languageOf(controller.recording.details.language),
    ),
    entry: 'spoken language',
  );
  if (language == null || !context.mounted) return;
  await writeRecording(context, controller, downloads, language: language.code);
}
