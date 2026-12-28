import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/common/studio/word_card.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';

class RecordingDesk extends StatelessWidget {
  final RecordingActions actions;
  final bool hasText;

  const RecordingDesk({
    super.key,
    required this.actions,
    required this.hasText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        if (hasText)
          TwinRow(
            left: WordCard(
              icon: Iconsax.note_copy,
              label: 'Save as note',
              onTap: actions.onSaveAsNote,
            ),
            right: WordCard(
              icon: Iconsax.copy_copy,
              label: 'Copy text',
              onTap: actions.onCopy,
            ),
          ),
        TwinRow(
          left: WordCard(
            icon: Iconsax.edit_2_copy,
            label: 'Rename',
            onTap: actions.onRename,
          ),
          right: WordCard(
            icon: Iconsax.trash_copy,
            label: 'Delete',
            onTap: actions.onDelete,
          ),
        ),
      ],
    );
  }
}
