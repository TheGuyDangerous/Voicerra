import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/calm/empty_words.dart';

class CalmNoNotes extends StatelessWidget {
  final VoidCallback onWrite;
  final VoidCallback onSpeak;

  const CalmNoNotes({super.key, required this.onWrite, required this.onSpeak});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EmptyWords(
          title: 'Nothing\nwritten\nyet',
          text: 'Notes keep what you write, and every transcript you save.',
        ),
        CalmRow(
          icon: Iconsax.edit_2_copy,
          title: 'Write the first one',
          onTap: onWrite,
        ),
        CalmRow(
          icon: Iconsax.microphone_copy,
          title: 'Say it instead',
          onTap: onSpeak,
        ),
      ],
    );
  }
}
