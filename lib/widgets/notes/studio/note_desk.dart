import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/half_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';

class NoteDesk extends StatelessWidget {
  final NoteActions actions;
  final bool isImportant;

  const NoteDesk({super.key, required this.actions, required this.isImportant});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        TwinRow(
          left: HalfCard(
            leading: IconDisc(
              icon: isImportant
                  ? Icons.star_rounded
                  : Icons.star_outline_rounded,
            ),
            title: isImportant ? 'Unstar' : 'Star',
            subtitle: isImportant ? 'It is on top' : 'Keep it on top',
            onTap: actions.onStar,
          ),
          right: HalfCard(
            leading: const IconDisc(icon: Iconsax.copy_copy),
            title: 'Copy',
            subtitle: 'The whole text',
            onTap: actions.onCopy,
          ),
        ),
        TwinRow(
          left: HalfCard(
            leading: const IconDisc(icon: Iconsax.export_1_copy),
            title: 'Share',
            subtitle: 'With any app',
            onTap: actions.onShare,
          ),
          right: HalfCard(
            leading: const IconDisc(icon: Iconsax.trash_copy),
            title: 'Delete',
            subtitle: 'You can undo it',
            onTap: actions.onDelete,
          ),
        ),
      ],
    );
  }
}
