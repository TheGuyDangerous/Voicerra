import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';

class MoreSheet extends StatelessWidget {
  final String title;
  final RecordingActions actions;
  final bool hasText;

  const MoreSheet({
    super.key,
    required this.title,
    required this.actions,
    required this.hasText,
  });

  @override
  Widget build(BuildContext context) {
    void choose(VoidCallback action) {
      Navigator.pop(context);
      action();
    }

    return AppSheet(
      title: title,
      children: [
        if (hasText)
          CalmRow(
            icon: Iconsax.note_add_copy,
            title: 'Save as note',
            onTap: () => choose(actions.onSaveAsNote),
          ),
        if (hasText)
          CalmRow(
            icon: Iconsax.copy_copy,
            title: 'Copy text',
            onTap: () => choose(actions.onCopy),
          ),
        CalmRow(
          icon: Iconsax.edit_2_copy,
          title: 'Rename',
          onTap: () => choose(actions.onRename),
        ),
        CalmRow(
          icon: Iconsax.trash_copy,
          title: 'Delete',
          onTap: () => choose(actions.onDelete),
        ),
      ],
    );
  }
}
