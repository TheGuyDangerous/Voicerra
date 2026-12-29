import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

class HomeSentence extends StatelessWidget {
  final SpokenLanguage language;
  final LiveTranslation translation;
  final HomeActions actions;

  const HomeSentence({
    super.key,
    required this.language,
    required this.translation,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SentenceLine(text: 'Hear'),
        SentenceLine(text: language.name, onTap: actions.onLanguage),
        if (actions.onReadingLanguage == null)
          const SentenceLine(text: 'Write it down')
        else ...[
          const SentenceLine(text: 'Write it in'),
          SentenceLine(
            text: (translation.language ?? asSpoken).name,
            onTap: actions.onReadingLanguage,
          ),
        ],
        const SizedBox(height: 16),
        CalmRow(
          icon: Iconsax.document_upload_copy,
          title: 'Open an audio file',
          subtitle: 'Its text is written on this device',
          onTap: actions.onOpenFile,
        ),
        CalmRow(
          icon: Iconsax.sound_copy,
          title: 'Read a text aloud',
          subtitle: 'Write or paste it, and hear it',
          onTap: actions.onReadAloud,
        ),
      ],
    );
  }
}
