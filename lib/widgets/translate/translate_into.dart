import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class TranslateInto extends StatelessWidget {
  final SpokenLanguage language;
  final VoidCallback onTap;

  const TranslateInto({super.key, required this.language, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ByLook(
      calm: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SentenceLine(text: 'Write it in'),
          SentenceLine(text: language.name, onTap: onTap),
          const SizedBox(height: 20),
        ],
      ),
      studio: LineCard(
        leading: LanguageDisc(language: language),
        title: language.name,
        subtitle: 'Translate into',
        onTap: onTap,
      ),
    );
  }
}
