import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class LastTextCard extends StatelessWidget {
  final SavedText text;
  final ValueChanged<SavedText> onText;

  const LastTextCard({super.key, required this.text, required this.onText});

  @override
  Widget build(BuildContext context) {
    final when = formatWhen(text.createdTime, DateTime.now());

    return DeskCard(
      leading: LanguageDisc(language: languageOf(text.language)),
      title: text.heading,
      subtitle: '$when, ${formatTime(text.length)}',
      onTap: () => onText(text),
    );
  }
}
