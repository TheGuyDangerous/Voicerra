import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/heard_language.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class HeardCard extends StatelessWidget {
  final SpokenLanguage chosen;
  final Transcript transcript;
  final VoidCallback onTap;

  const HeardCard({
    super.key,
    required this.chosen,
    required this.transcript,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heard = HeardLanguage(chosen: chosen, found: transcript.language);

    return StudioCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Row(
            spacing: 12,
            children: [
              LanguageDisc(language: heard.language),
              Expanded(
                child: LabelLine(
                  label: heard.source,
                  name: heard.language.name,
                ),
              ),
            ],
          ),
          if (transcript.isEmpty)
            Text(HeardLanguage.hint, style: theme.textTheme.titleSmall),
        ],
      ),
    );
  }
}
