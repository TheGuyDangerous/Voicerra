import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/calm/word_action.dart';
import 'package:voicerra/widgets/common/calm/word_actions.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';

class TextDock extends StatelessWidget {
  final TextActions actions;
  final bool canDelete;

  const TextDock({super.key, required this.actions, required this.canDelete});

  @override
  Widget build(BuildContext context) {
    return WordActions(
      actions: [
        WordAction(
          icon: Iconsax.copy_copy,
          label: 'Copy',
          onTap: actions.onCopy,
        ),
        WordAction(
          icon: Iconsax.note_add_copy,
          label: 'Save as note',
          onTap: actions.onSaveAsNote,
        ),
        if (canDelete)
          WordAction(
            icon: Iconsax.trash_copy,
            label: 'Delete',
            onTap: actions.onDelete,
          ),
      ],
    );
  }
}
