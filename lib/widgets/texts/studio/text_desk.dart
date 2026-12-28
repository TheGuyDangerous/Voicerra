import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/texts/text_actions.dart';

class TextDesk extends StatelessWidget {
  final TextActions actions;
  final bool canDelete;

  const TextDesk({super.key, required this.actions, required this.canDelete});

  @override
  Widget build(BuildContext context) {
    final note = DeskCard(
      leading: const IconDisc(icon: Iconsax.note_copy),
      title: 'Save as note',
      subtitle: 'Then you can edit it',
      onTap: actions.onSaveAsNote,
    );

    if (!canDelete) return note;
    return TwinRow(
      left: note,
      right: DeskCard(
        leading: const IconDisc(icon: Iconsax.trash_copy),
        title: 'Delete',
        subtitle: 'You can undo it',
        onTap: actions.onDelete,
      ),
    );
  }
}
