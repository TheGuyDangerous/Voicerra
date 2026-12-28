import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class SpokenLanguageSheet extends StatelessWidget {
  final ValueChanged<SpokenLanguage>? onSelected;

  const SpokenLanguageSheet({super.key, this.onSelected});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: SpeechSettings.instance,
      builder: (context, language, _) => LanguageSheet(
        title: 'You speak',
        subtitle: 'It finds the language by itself, or you choose one.',
        languages: [anyLanguage, ...spokenLanguages],
        selected: language,
        onSelected: onSelected,
      ),
    );
  }
}
