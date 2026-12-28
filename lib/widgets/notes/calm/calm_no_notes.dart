import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';

class CalmNoNotes extends StatelessWidget {
  final VoidCallback onWrite;
  final VoidCallback onSpeak;

  const CalmNoNotes({super.key, required this.onWrite, required this.onSpeak});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'Nothing\nwritten\nyet',
            style: theme.textTheme.displayLarge?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Notes keep what you write, and every transcript you save.',
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 32),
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
