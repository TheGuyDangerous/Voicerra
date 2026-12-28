import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/voice/studio/script_bar.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class ScriptStage extends StatelessWidget {
  final VoiceController controller;
  final VoiceActions actions;

  const ScriptStage({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StudioCard(
      color: theme.colorScheme.primaryContainer,
      padding: const EdgeInsets.fromLTRB(20, 12, 8, 8),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextField(
              controller: controller.text,
              minLines: 4,
              maxLines: 8,
              cursorColor: color,
              textCapitalization: TextCapitalization.sentences,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                height: 1.5,
                color: color,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Write or paste any text',
                hintStyle: TextStyle(color: color.withValues(alpha: 0.7)),
              ),
            ),
          ),
          ScriptBar(controller: controller, actions: actions),
        ],
      ),
    );
  }
}
