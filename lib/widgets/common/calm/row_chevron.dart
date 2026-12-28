import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class RowChevron extends StatelessWidget {
  const RowChevron({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Transform.translate(
      offset: const Offset(5, 0),
      child: Icon(
        Iconsax.arrow_right_3_copy,
        size: 18,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
