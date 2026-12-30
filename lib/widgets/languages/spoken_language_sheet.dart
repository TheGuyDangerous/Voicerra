import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class SpokenLanguageSheet extends StatelessWidget {
  final ValueChanged<SpokenLanguage>? onSelected;

  const SpokenLanguageSheet({super.key, this.onSelected});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: SpeechSettings.instance,
      builder: (context, language, _) {
        final isTiny = SpeechSettings.instance.choice == SpeechChoice.tiny;
        return LanguageSheet(
          title: 'You speak',
          subtitle: isTiny
              ? 'Tiny ASR writes the language you choose.'
              : 'It finds the language by itself, or you choose one.',
          languages: isTiny
              ? const [hinglishLanguage]
              : SpeechSettings.instance.languages,
          groups: isTiny ? tinyLanguageGroups : const {},
          selected: language,
          onSelected: onSelected,
        );
      },
    );
  }
}
