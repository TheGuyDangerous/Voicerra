import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/split/entry_hint.dart';
import 'package:voicerra/widgets/common/split/split_page.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';
import 'package:voicerra/widgets/texts/text_tile.dart';

class TextList extends StatelessWidget {
  final String title;
  final Widget button;
  final Widget? search;
  final List<SavedText> texts;
  final RowActions actions;
  final Widget? end;

  const TextList({
    super.key,
    required this.title,
    required this.button,
    required this.texts,
    required this.actions,
    this.search,
    this.end,
  });

  @override
  Widget build(BuildContext context) {
    return SplitPage(
      hint: const EntryHint(
        icon: Iconsax.document_text_copy,
        text: 'Choose a text to open it here.',
      ),
      list: PageFrame(
        title: title,
        button: button,
        children: [
          ?search,
          for (final text in texts)
            ChosenRow(
              entry: text.id,
              child: TextTile(text: text, actions: actions),
            ),
          ?end,
        ],
      ),
    );
  }
}
