import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/utils/spoken_name.dart';
import 'package:voicerra/widgets/languages/language_half.dart';
import 'package:voicerra/widgets/languages/language_pair.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class SpokenCard extends StatelessWidget {
  final SavedText text;
  final SpokenLanguage? reading;
  final VoidCallback? onReadingLanguage;
  final String? note;

  const SpokenCard({
    super.key,
    required this.text,
    required this.reading,
    required this.onReadingLanguage,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    return LanguagePair(
      note: note,
      spoken: LanguageHalf(
        label: 'Spoken',
        name: text.language.isEmpty ? 'Not found' : spokenName(text),
        language: languageOf(text.language),
      ),
      reading: onReadingLanguage == null
          ? null
          : LanguageHalf(
              label: 'You read',
              language: reading ?? asSpoken,
              isBright: reading != null,
              onTap: onReadingLanguage,
            ),
    );
  }
}
