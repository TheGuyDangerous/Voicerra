import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class NoNotesCard extends StatelessWidget {
  const NoNotesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 56),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outlineVariant, width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(Iconsax.note_copy, size: 76, color: colors.primary),
          const SizedBox(height: 20),
          Text('No notes yet', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Say something and keep it.\nTwo ways to make the first one:',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
