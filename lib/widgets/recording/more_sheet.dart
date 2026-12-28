import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';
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

    final rows = [
      if (hasText)
        ItemRow(
          icon: Iconsax.note_add_copy,
          title: 'Save as note',
          subtitle: 'Then you can edit it',
          isOnSheet: true,
          onTap: () => choose(actions.onSaveAsNote),
        ),
      if (hasText)
        ItemRow(
          icon: Iconsax.copy_copy,
          title: 'Copy text',
          subtitle: 'To paste it somewhere else',
          isOnSheet: true,
          onTap: () => choose(actions.onCopy),
        ),
      ItemRow(
        icon: Iconsax.edit_2_copy,
        title: 'Rename',
        subtitle: 'A new name for the recording',
        isOnSheet: true,
        onTap: () => choose(actions.onRename),
      ),
      ItemRow(
        icon: Iconsax.trash_copy,
        title: 'Delete',
        subtitle: 'It is gone for good',
        isOnSheet: true,
        onTap: () => choose(actions.onDelete),
      ),
    ];

    return AppSheet(
      title: title,
      children: [
        for (final row in rows)
          Padding(
            padding: EdgeInsets.only(bottom: LookScope.of(context).look.gap),
            child: row,
          ),
      ],
    );
  }
}
