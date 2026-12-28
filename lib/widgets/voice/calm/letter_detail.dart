import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_text.dart';
import 'package:voicerra/widgets/voice/text_detail.dart';

class LetterDetail extends StatelessWidget {
  final VoiceText text;
  final VoidCallback onLanguage;

  const LetterDetail({super.key, required this.text, required this.onLanguage});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: text.isEmpty ? null : onLanguage,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                spacing: 4,
                children: [
                  Flexible(
                    child: Text(
                      textDetail(text),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  if (!text.isEmpty)
                    const Icon(Iconsax.arrow_down_1_copy, size: 14),
                ],
              ),
            ),
          ),
        ),
        if (!text.isEmpty)
          TextButton(
            onPressed: text.field.clear,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              alignment: Alignment.centerRight,
            ),
            child: Text('Clear', style: theme.textTheme.titleSmall),
          ),
      ],
    );
  }
}
