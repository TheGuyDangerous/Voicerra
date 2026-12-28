import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/voice/text_detail.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class ScriptBar extends StatelessWidget {
  final VoiceController controller;
  final VoiceActions actions;

  const ScriptBar({super.key, required this.controller, required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    final isEmpty = controller.isEmpty;

    return IconTheme.merge(
      data: IconThemeData(color: color, size: 22),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: isEmpty ? null : actions.onLanguage,
              child: Container(
                alignment: Alignment.centerLeft,
                constraints: const BoxConstraints(minHeight: 48),
                child: Text(
                  textDetail(controller),
                  style: theme.textTheme.titleSmall?.copyWith(color: color),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: isEmpty ? actions.onPaste : controller.text.clear,
            tooltip: isEmpty ? 'Paste' : 'Clear text',
            icon: Icon(isEmpty ? Iconsax.clipboard_text_copy : Icons.close),
          ),
          IconButton(
            onPressed: actions.onTakeText,
            tooltip: 'Take a note or transcript',
            icon: const Icon(Iconsax.note_copy),
          ),
        ],
      ),
    );
  }
}
