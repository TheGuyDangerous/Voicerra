import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/clipboard.dart';

class CopyButton extends StatelessWidget {
  final String text;

  const CopyButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return IconButton(
      onPressed: () => copyToClipboard(text),
      tooltip: 'Copy text',
      color: theme.colorScheme.primary,
      icon: const Icon(Iconsax.copy_copy, size: 22),
    );
  }
}
