import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class SpokenCard extends StatelessWidget {
  final String name;
  final SpokenLanguage language;
  final DateTime time;
  final String detail;

  const SpokenCard({
    super.key,
    required this.name,
    required this.language,
    required this.time,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      child: Row(
        spacing: 12,
        children: [
          LanguageDisc(language: language),
          Expanded(
            child: LabelLine(label: 'Spoken', name: name),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 2,
            children: [
              Text(
                formatSpokenAt(time, DateTime.now()),
                style: theme.textTheme.titleSmall,
              ),
              Text(detail, style: theme.textTheme.titleSmall),
            ],
          ),
        ],
      ),
    );
  }
}
