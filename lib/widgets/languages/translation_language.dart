import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

Future<SpokenLanguage?> pickTranslationLanguage(
  BuildContext context,
  SpokenLanguage selected,
) {
  final others = {...translationLanguages}.difference({...indianLanguages});

  return showAppSheet<SpokenLanguage>(
    context,
    LanguageSheet(
      title: 'Translate into',
      subtitle: 'The language of your text is found by itself.',
      languages: [selected],
      groups: {
        'Indian languages': indianLanguages,
        'Other languages': others.toList(),
      },
      selected: selected,
    ),
  );
}
