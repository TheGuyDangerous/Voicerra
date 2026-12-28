import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class SpokenCard extends StatelessWidget {
  final SavedText text;

  const SpokenCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final language = languageOf(text.language);
    final isFound = text.language.isNotEmpty;

    return StudioCard(
      child: Row(
        spacing: 12,
        children: [
          LanguageDisc(language: language),
          Expanded(
            child: LabelLine(
              label: 'Spoken',
              name: isFound ? language.name : 'Language not found',
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 2,
            children: [
              Text(
                formatSpokenAt(text.createdTime, DateTime.now()),
                style: theme.textTheme.titleSmall,
              ),
              Text(
                formatLength(text.length),
                style: theme.textTheme.titleSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
