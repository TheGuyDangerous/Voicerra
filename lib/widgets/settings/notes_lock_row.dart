import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/unlock_notes.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';

class NotesLockRow extends StatelessWidget {
  static const String _title = 'Lock the notes';
  static const String _text =
      'Hides them in the app until you unlock. It does not encrypt them.';

  const NotesLockRow({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: NotesLock.instance,
      builder: (context, _) {
        final isOn = NotesLock.instance.isOn;
        final button = Switch.adaptive(
          value: isOn,
          onChanged: (value) => turnNotesLock(context, value),
        );
        return MergeSemantics(
          child: ByLook(
            calm: CalmRow(
              icon: Iconsax.lock_1_copy,
              title: _title,
              subtitle: _text,
              trailing: button,
              onTap: () => turnNotesLock(context, !isOn),
            ),
            studio: LineCard(
              leading: const IconDisc(icon: Iconsax.lock_1_copy),
              title: _title,
              subtitle: _text,
              subtitleLines: 5,
              trailing: button,
              onTap: () => turnNotesLock(context, !isOn),
            ),
          ),
        );
      },
    );
  }
}
