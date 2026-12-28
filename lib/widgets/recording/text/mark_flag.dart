import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class MarkFlag extends StatelessWidget {
  const MarkFlag({super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(
      Iconsax.flag,
      size: 18,
      color: Theme.of(context).colorScheme.primary,
      semanticLabel: 'Mark',
    );
  }
}
