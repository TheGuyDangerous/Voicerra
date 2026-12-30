import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/place_change.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/read_to_me_row.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';

class RowSheet extends StatelessWidget {
  final SavedText text;
  final RowActions actions;

  const RowSheet({super.key, required this.text, required this.actions});

  void _choose(BuildContext context, ValueChanged<SavedText> action) {
    Navigator.pop(context);
    action(text);
  }

  void _move(BuildContext context, TextPlace place) {
    Navigator.pop(context);
    actions.onMove(text, place);
  }

  @override
  Widget build(BuildContext context) {
    final rows = [
      for (final change in PlaceChange.of(text.place))
        ItemRow(
          icon: change.icon,
          title: change.title,
          subtitle: change.subtitle,
          isOnSheet: true,
          onTap: () => _move(context, change.place),
        ),
      ReadToMeRow(
        isOnSheet: true,
        onTap: () => _choose(context, actions.onRead),
      ),
      ItemRow(
        icon: Iconsax.export_1_copy,
        title: 'Share',
        subtitle: 'As text or as subtitles',
        isOnSheet: true,
        onTap: () => _choose(context, actions.onShare),
      ),
      ItemRow(
        icon: Iconsax.note_add_copy,
        title: 'Save as note',
        subtitle: 'Then you can edit it',
        isOnSheet: true,
        onTap: () => _choose(context, actions.onSaveAsNote),
      ),
      ItemRow(
        icon: Iconsax.trash_copy,
        title: 'Delete',
        subtitle: 'You can undo it',
        isOnSheet: true,
        onTap: () => _choose(context, actions.onDelete),
      ),
    ];

    return AppSheet(
      title: text.heading,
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
