import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/language_sheet_state.dart';

Future<bool> chooseSpokenLanguage(BuildContext context) async {
  final settings = SpeechSettings.instance;
  final language = await showAppSheet<SpokenLanguage>(
    context,
    LanguageSheet(selected: settings.value),
  );
  if (language == null || language == settings.value) return false;
  await settings.choose(language);
  return true;
}

class LanguageSheet extends StatefulWidget {
  final SpokenLanguage selected;

  const LanguageSheet({super.key, required this.selected});

  @override
  State<LanguageSheet> createState() => LanguageSheetState();
}
