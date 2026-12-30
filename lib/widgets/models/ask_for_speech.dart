import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/languages/choose_spoken_language.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

Future<bool> askForSpeechModel(
  BuildContext context,
  ModelDownloads? downloads, {
  String? language,
}) async {
  final settings = SpeechSettings.instance;
  final source = downloads ?? ModelDownloads.instance;
  final model = await settings.loadModel(language);
  if (await source.store.isInstalled(model)) return true;
  if (!context.mounted) return false;
  if ((language ?? '').isEmpty && canUseTinyAsr && settings.needsLanguage) {
    await chooseSpokenLanguage(context, downloads);
    if (!context.mounted || settings.needsLanguage) return false;
  }
  final code = settings.codeFor(language);
  return askForModel(
    context,
    settings.modelFor(code),
    downloads,
    code.isEmpty ? null : 'Get ${languageOf(code).name}',
  );
}
