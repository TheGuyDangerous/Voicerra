import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/language_sheet_state.dart';

Future<bool> chooseSpokenLanguage(BuildContext context) async {
  final settings = SpeechSettings.instance;
  final language = await showAppSheet<SpokenLanguage>(
    context,
    LanguageSheet(
      title: 'You speak',
      subtitle: 'It finds the language by itself, or you choose one.',
      languages: const [anyLanguage, ...spokenLanguages],
      selected: settings.value,
    ),
  );
  if (language == null || language == settings.value) return false;
  await settings.choose(language);
  return true;
}

class LanguageSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<SpokenLanguage> languages;
  final SpokenLanguage? selected;

  const LanguageSheet({
    super.key,
    required this.title,
    required this.subtitle,
    required this.languages,
    required this.selected,
  });

  @override
  State<LanguageSheet> createState() => LanguageSheetState();
}
