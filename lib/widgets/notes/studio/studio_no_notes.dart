import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/common/studio/empty_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';

class StudioNoNotes extends StatelessWidget {
  final VoidCallback onWrite;
  final VoidCallback onSpeak;

  const StudioNoNotes({
    super.key,
    required this.onWrite,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        const EmptyCard(
          icon: Iconsax.note_copy,
          title: 'No notes yet',
          text: 'Say something and keep it.\nTwo ways to make the first one:',
        ),
        TwinRow(
          left: DeskCard(
            leading: const IconDisc(icon: Iconsax.microphone_copy),
            title: 'Speak it',
            subtitle: 'In 77 languages and Hinglish',
            onTap: onSpeak,
          ),
          right: DeskCard(
            leading: const IconDisc(icon: Iconsax.edit_2_copy),
            title: 'Type it',
            subtitle: 'With the keyboard',
            onTap: onWrite,
          ),
        ),
      ],
    );
  }
}
