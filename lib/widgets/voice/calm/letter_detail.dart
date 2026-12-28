import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/voice/text_detail.dart';

class LetterDetail extends StatelessWidget {
  final VoiceController controller;
  final VoidCallback onLanguage;

  const LetterDetail({
    super.key,
    required this.controller,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: controller.isEmpty ? null : onLanguage,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                spacing: 4,
                children: [
                  Flexible(
                    child: Text(
                      textDetail(controller),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  if (!controller.isEmpty)
                    const Icon(Iconsax.arrow_down_1_copy, size: 14),
                ],
              ),
            ),
          ),
        ),
        if (!controller.isEmpty)
          TextButton(
            onPressed: controller.text.clear,
            child: Text('Clear', style: theme.textTheme.titleSmall),
          ),
      ],
    );
  }
}
