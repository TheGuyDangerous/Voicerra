import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/place_change.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';
import 'package:voicerra/widgets/texts/swipe_back.dart';

class TextTouch extends StatelessWidget {
  final SavedText text;
  final RowActions actions;
  final Widget child;

  const TextTouch({
    super.key,
    required this.text,
    required this.actions,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isArchived = text.place == TextPlace.archived;
    final change = PlaceChange.of(text.place).first;
    final left = isArchived ? Iconsax.trash_copy : PlaceChange.archive.icon;

    return Dismissible(
      key: ValueKey(text.id),
      background: SwipeBack(
        icon: change.icon,
        label: change.title,
        isLeft: true,
      ),
      secondaryBackground: SwipeBack(
        icon: left,
        label: isArchived ? 'Delete' : PlaceChange.archive.title,
        isLeft: false,
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          actions.onMove(text, change.place);
        } else if (isArchived) {
          actions.onDelete(text);
        } else {
          actions.onMove(text, TextPlace.archived);
        }
        return false;
      },
      child: GestureDetector(
        onLongPress: () {
          Feedback.forLongPress(context);
          actions.onMore(text);
        },
        child: child,
      ),
    );
  }
}
