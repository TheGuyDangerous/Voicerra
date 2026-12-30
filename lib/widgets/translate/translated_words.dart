import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/copy_button.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/translate/translate_actions.dart';

class TranslatedWords extends StatelessWidget {
  final String text;
  final TranslateActions actions;

  const TranslatedWords({super.key, required this.text, required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SelectableText(text, style: theme.textTheme.titleLarge),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: actions.onRead,
              tooltip: 'Read it aloud',
              color: color,
              icon: const Icon(Iconsax.volume_high_copy, size: 22),
            ),
            IconButton(
              onPressed: actions.onShare,
              tooltip: 'Share',
              color: color,
              icon: const Icon(Iconsax.export_copy, size: 22),
            ),
            CopyButton(text: text),
          ],
        ),
      ],
    );

    return ByLook(
      calm: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: words,
      ),
      studio: StudioCard(child: words),
    );
  }
}
