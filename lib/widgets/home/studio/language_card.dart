import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/studio/label_choice.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/studio/script_discs.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class LanguageCard extends StatelessWidget {
  final SpokenLanguage language;
  final LiveTranslation translation;
  final HomeActions actions;

  const LanguageCard({
    super.key,
    required this.language,
    required this.translation,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return StudioCard(
      padding: const EdgeInsets.only(top: 16, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: ScriptDiscs(),
          ),
          const Spacer(),
          const SizedBox(height: 6),
          LabelChoice(
            label: 'You speak',
            name: language.name,
            onTap: actions.onLanguage,
          ),
          if (actions.onReadingLanguage != null)
            LabelChoice(
              label: 'You read',
              name: (translation.language ?? asSpoken).name,
              onTap: actions.onReadingLanguage,
            ),
        ],
      ),
    );
  }
}
