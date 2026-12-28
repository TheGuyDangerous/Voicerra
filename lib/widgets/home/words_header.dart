import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/copy_button.dart';

class WordsHeader extends StatelessWidget {
  final String text;
  final VoidCallback onClear;

  const WordsHeader({super.key, required this.text, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(
            child: Text('Your words', style: theme.textTheme.headlineSmall),
          ),
          CopyButton(text: text),
          Transform.translate(
            offset: const Offset(12, 0),
            child: IconButton(
              onPressed: onClear,
              tooltip: 'Clear text',
              color: theme.colorScheme.primary,
              icon: const Icon(Iconsax.trash_copy, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}
