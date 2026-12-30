import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/ready_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/spoken_language_sheet.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';

Future<bool> chooseSpokenLanguage(
  BuildContext context, [
  ModelDownloads? downloads,
]) async {
  final source = downloads ?? ModelDownloads.instance;
  final ready = await readyLanguages(source.store);
  if (!context.mounted) return false;
  final language = await showAppSheet<SpokenLanguage>(
    context,
    SpokenLanguageSheet(ready: ready),
  );
  if (language == null || !context.mounted) return false;
  return takeSpokenLanguage(context, language, source);
}

Future<bool> takeSpokenLanguage(
  BuildContext context,
  SpokenLanguage language,
  ModelDownloads downloads,
) async {
  final settings = SpeechSettings.instance;
  final code = language.code;
  final isReady = await askForSpeechModel(context, downloads, language: code);
  final isLoading = downloads.stateOf(settings.modelFor(code)) != null;
  if (!isReady && !isLoading) return false;
  final isNew = settings.needsLanguage || language != settings.value;
  if (isNew) await settings.choose(language);
  return isNew;
}
