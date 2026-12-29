import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/unlock_notes.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/empty_words.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/studio/empty_card.dart';

class LockedNotes extends StatelessWidget {
  static const String _text = 'They open with the lock of your device.';

  final VoidCallback? onBack;

  const LockedNotes({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Notes',
      button: const SizedBox.shrink(),
      children: [
        const ByLook(
          calm: EmptyWords(title: 'Locked', text: _text),
          studio: EmptyCard(
            icon: Iconsax.lock_1_copy,
            title: 'Notes are locked',
            text: _text,
          ),
        ),
        ItemRow(
          icon: Iconsax.unlock_copy,
          title: 'Unlock',
          subtitle: 'With your face, finger or device code',
          onTap: () => unlockNotes(context),
        ),
        if (onBack != null)
          ItemRow(
            icon: Iconsax.arrow_left_2_copy,
            title: 'Back',
            subtitle: 'The notes stay locked',
            onTap: onBack,
          ),
      ],
    );
  }
}
