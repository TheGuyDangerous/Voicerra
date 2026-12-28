import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class SampleCheck extends StatelessWidget {
  final String text;
  final bool isGood;

  const SampleCheck({super.key, required this.text, required this.isGood});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      checked: isGood,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          spacing: 12,
          children: [
            Icon(
              isGood ? Iconsax.tick_circle_copy : Iconsax.more_circle_copy,
              size: 22,
              color: isGood ? colors.primary : colors.outline,
            ),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: isGood ? null : colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
