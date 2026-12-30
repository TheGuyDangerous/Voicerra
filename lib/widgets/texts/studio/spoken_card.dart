import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/utils/spoken_name.dart';
import 'package:voicerra/utils/spoken_names.dart';
import 'package:voicerra/widgets/languages/language_half.dart';
import 'package:voicerra/widgets/languages/language_pair.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class SpokenCard extends StatelessWidget {
  final SavedText text;
  final SpokenLanguage? reading;
  final VoidCallback? onReadingLanguage;

  const SpokenCard({
    super.key,
    required this.text,
    required this.reading,
    required this.onReadingLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final languages = text.languages;
    final hasMany = languages.length > 1;

    return LanguagePair(
      spoken: LanguageHalf(
        label: 'Spoken',
        name: hasMany
            ? '${languages.length} languages'
            : (languages.isEmpty ? 'Not found' : spokenName(text)),
        language: hasMany ? anyLanguage : languageOf(text.language),
      ),
      reading: onReadingLanguage == null
          ? null
          : LanguageHalf(
              label: 'You read',
              language: reading ?? asSpoken,
              isBright: reading != null,
              onTap: onReadingLanguage,
            ),
      note: hasMany ? spokenNames(languages) : null,
    );
  }
}
