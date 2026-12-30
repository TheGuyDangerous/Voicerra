import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/text_when.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/languages/language_discs.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';
import 'package:voicerra/widgets/texts/text_touch.dart';

class LastTextCard extends StatelessWidget {
  final SavedText text;
  final RowActions actions;

  const LastTextCard({super.key, required this.text, required this.actions});

  @override
  Widget build(BuildContext context) {
    final when = textWhen(text);

    return TextTouch(
      text: text,
      actions: actions,
      child: DeskCard(
        leading: LanguageDiscs(codes: text.languages),
        title: text.heading,
        subtitle: '$when, ${formatTime(text.length)}',
        onTap: () => actions.onOpen(text),
      ),
    );
  }
}
