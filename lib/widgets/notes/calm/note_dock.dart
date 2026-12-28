import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/calm/word_action.dart';
import 'package:voicerra/widgets/common/calm/word_actions.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';

class NoteDock extends StatelessWidget {
  final NoteActions actions;
  final bool isImportant;

  const NoteDock({super.key, required this.actions, required this.isImportant});

  @override
  Widget build(BuildContext context) {
    return WordActions(
      actions: [
        WordAction(
          icon: isImportant ? Icons.star_rounded : Icons.star_outline_rounded,
          label: isImportant ? 'Unstar' : 'Star',
          onTap: actions.onStar,
        ),
        WordAction(
          icon: Iconsax.copy_copy,
          label: 'Copy',
          onTap: actions.onCopy,
        ),
        WordAction(
          icon: Iconsax.export_1_copy,
          label: 'Share',
          onTap: actions.onShare,
        ),
        WordAction(
          icon: Iconsax.trash_copy,
          label: 'Delete',
          onTap: actions.onDelete,
        ),
      ],
    );
  }
}
