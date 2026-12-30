import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_text.dart';
import 'package:voicerra/widgets/common/studio/stage_field.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/voice/studio/script_bar.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class ScriptStage extends StatelessWidget {
  final VoiceText text;
  final VoiceActions actions;

  const ScriptStage({super.key, required this.text, required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      color: theme.colorScheme.primaryContainer,
      padding: const EdgeInsets.fromLTRB(20, 12, 8, 8),
      child: Column(
        children: [
          StageField(controller: text.field),
          ScriptBar(text: text, actions: actions),
        ],
      ),
    );
  }
}
