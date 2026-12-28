import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/home/home_actions.dart';

class HomeSentence extends StatelessWidget {
  final SpokenLanguage language;
  final HomeActions actions;

  const HomeSentence({
    super.key,
    required this.language,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SentenceLine(text: 'Hear'),
        SentenceLine(text: language.name, onTap: actions.onLanguage),
        const SentenceLine(text: 'Write it down'),
        const SizedBox(height: 16),
        CalmRow(
          icon: Iconsax.document_upload_copy,
          title: 'Open an audio file',
          subtitle: 'Its text is written on this device',
          onTap: actions.onOpenFile,
        ),
        CalmRow(
          icon: Iconsax.translate_copy,
          title: 'Translate a text',
          subtitle: 'Type it and read it in English',
          onTap: actions.onTranslate,
        ),
      ],
    );
  }
}
