import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class CheckMark extends StatelessWidget {
  final bool isGood;

  const CheckMark({super.key, required this.isGood});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Icon(
      isGood ? Iconsax.tick_circle : Iconsax.more_circle_copy,
      color: isGood ? colors.primary : colors.onSurfaceVariant,
    );
  }
}
