import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/language_sheet_state.dart';
import 'package:voicerra/widgets/languages/spoken_language_sheet.dart';

Future<bool> chooseSpokenLanguage(BuildContext context) async {
  final settings = SpeechSettings.instance;
  final language = await showAppSheet<SpokenLanguage>(
    context,
    const SpokenLanguageSheet(),
  );
  if (language == null || language == settings.value) return false;
  await settings.choose(language);
  return true;
}

class LanguageSheet extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<SpokenLanguage> languages;
  final Map<String, List<SpokenLanguage>> groups;
  final SpokenLanguage? selected;
  final ValueChanged<SpokenLanguage>? onSelected;

  const LanguageSheet({
    super.key,
    required this.title,
    required this.subtitle,
    required this.languages,
    required this.selected,
    this.groups = const {},
    this.onSelected,
  });

  @override
  State<LanguageSheet> createState() => LanguageSheetState();
}
