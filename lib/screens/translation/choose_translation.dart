import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/translation_model.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

bool canTranslate(TextTranslation? translation) =>
    TranslationSupport.isAvailable &&
    (translation?.original.isNotEmpty ?? false);

Future<void> translateText(
  BuildContext context,
  TextTranslation translation, [
  ModelDownloads? downloads,
  SpokenLanguage? language,
]) async {
  final next =
      language ??
      await pickReadingLanguage(
        context,
        subtitle: 'This text is turned into the language you choose, offline.',
        selected: translation.isShown ? translation.language : null,
        first: translation.started,
      );
  if (next == null || !context.mounted) return;
  if (next == asSpoken) return translation.show(isTranslated: false);
  if (!await askForModel(context, translationModel, downloads)) return;
  if (context.mounted) await translation.choose(next);
}
