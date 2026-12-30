import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/heard_language.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/languages/language_half.dart';
import 'package:voicerra/widgets/languages/language_pair.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class HeardCard extends StatelessWidget {
  final SpokenLanguage chosen;
  final Transcript transcript;
  final LiveTranslation translation;
  final HomeActions actions;

  const HeardCard({
    super.key,
    required this.chosen,
    required this.transcript,
    required this.translation,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final heard = HeardLanguage(
      chosen: chosen,
      found: transcript.language,
      all: transcript.languages,
    );
    final notes = [
      heard.source,
      ?translation.promise,
      if (transcript.isEmpty) HeardLanguage.hint,
    ];

    return LanguagePair(
      spoken: LanguageHalf(
        label: 'Heard',
        language: heard.language,
        onTap: actions.onLanguage,
      ),
      reading: actions.onReadingLanguage == null
          ? null
          : LanguageHalf(
              label: 'You read',
              language: translation.language ?? asSpoken,
              isBright: translation.language != null,
              onTap: actions.onReadingLanguage,
            ),
      note: notes.join('\n'),
    );
  }
}
