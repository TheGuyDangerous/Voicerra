import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class EmptyNotes extends StatelessWidget {
  const EmptyNotes({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.outline;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(width: double.infinity, height: 120),
        Icon(Iconsax.note_1_copy, color: color, size: 120),
        const SizedBox(height: 20),
        Text(
          'empty!',
          style: theme.textTheme.titleLarge?.copyWith(color: color),
        ),
      ],
    );
  }
}
