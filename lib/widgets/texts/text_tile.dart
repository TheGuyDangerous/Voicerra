import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/texts/calm/text_row.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';
import 'package:voicerra/widgets/texts/studio/recent_card.dart';
import 'package:voicerra/widgets/texts/text_touch.dart';

class TextTile extends StatelessWidget {
  final SavedText text;
  final RowActions actions;

  const TextTile({super.key, required this.text, required this.actions});

  @override
  Widget build(BuildContext context) {
    return TextTouch(
      text: text,
      actions: actions,
      child: ByLook(
        calm: TextRow(text: text, onTap: () => actions.onOpen(text)),
        studio: RecentCard(text: text, onTap: () => actions.onOpen(text)),
      ),
    );
  }
}
