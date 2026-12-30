import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';

class SpokenLanguageSheet extends StatelessWidget {
  final List<SpokenLanguage> ready;
  final ValueChanged<SpokenLanguage>? onSelected;

  const SpokenLanguageSheet({
    super.key,
    this.ready = const [],
    this.onSelected,
  });

  List<SpokenLanguage> get _first {
    if (!canUseTinyAsr) return SpeechSettings.instance.languages;
    return [if (!ready.contains(hinglishLanguage)) hinglishLanguage];
  }

  @override
  Widget build(BuildContext context) {
    final settings = SpeechSettings.instance;

    return ValueListenableBuilder(
      valueListenable: settings,
      builder: (context, language, _) => LanguageSheet(
        title: 'You speak',
        subtitle: canUseTinyAsr
            ? 'Choose the language before you talk. A new one needs one small '
                  'download.'
            : 'It finds the language by itself, or you choose one.',
        languages: _first,
        groups: canUseTinyAsr ? tinyLanguageGroups(ready) : const {},
        selected: settings.needsLanguage && canUseTinyAsr ? null : language,
        onSelected: onSelected,
      ),
    );
  }
}
