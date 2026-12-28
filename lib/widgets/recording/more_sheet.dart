import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/read_to_me_row.dart';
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

  void _choose(BuildContext context, VoidCallback action) {
    Navigator.pop(context);
    action();
  }

  @override
  Widget build(BuildContext context) {
    final rows = [
      if (hasText)
        ReadToMeRow(
          isOnSheet: true,
          onTap: () => _choose(context, actions.onRead),
        ),
      if (hasText)
        ItemRow(
          icon: Iconsax.note_add_copy,
          title: 'Save as note',
          subtitle: 'Then you can edit it',
          isOnSheet: true,
          onTap: () => _choose(context, actions.onSaveAsNote),
        ),
      if (hasText)
        ItemRow(
          icon: Iconsax.copy_copy,
          title: 'Copy text',
          subtitle: 'To paste it somewhere else',
          isOnSheet: true,
          onTap: () => _choose(context, actions.onCopy),
        ),
      ItemRow(
        icon: Iconsax.edit_2_copy,
        title: 'Rename',
        subtitle: 'A new name for the recording',
        isOnSheet: true,
        onTap: () => _choose(context, actions.onRename),
      ),
      ItemRow(
        icon: Iconsax.trash_copy,
        title: 'Delete',
        subtitle: 'It is gone for good',
        isOnSheet: true,
        onTap: () => _choose(context, actions.onDelete),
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
