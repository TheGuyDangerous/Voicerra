import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/clipboard.dart';

class TranscriptHeader extends StatelessWidget {
  final String text;
  final VoidCallback? onClear;

  const TranscriptHeader({super.key, required this.text, this.onClear});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Transcribed Text',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
          ),
          if (onClear != null)
            IconButton(
              onPressed: onClear,
              tooltip: 'Clear text',
              icon: const Icon(Iconsax.trash_copy, size: 20),
            ),
          IconButton.filled(
            onPressed: () => copyToClipboard(text),
            tooltip: 'Copy text',
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xff272727),
              foregroundColor: Colors.white70,
            ),
            icon: const Icon(Iconsax.copy_copy, size: 20),
          ),
        ],
      ),
    );
  }
}
