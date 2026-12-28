import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/widgets/common/read_text.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/wave.dart';

class ReadAloudStage extends StatelessWidget {
  final OwnVoiceController controller;

  const ReadAloudStage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            controller.isChecking ? 'Checking the words' : 'Read this aloud',
            style: theme.textTheme.titleSmall?.copyWith(color: color),
          ),
          const SizedBox(height: 8),
          ReadText(
            text: controller.sentence,
            letters:
                controller.reading?.lettersRead ?? controller.sentence.length,
            restColor: color.withValues(alpha: 0.62),
            style: theme.textTheme.titleLarge?.copyWith(
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          const SizedBox(height: 20),
          ValueListenableBuilder(
            valueListenable: controller.microphone.meter,
            builder: (_, levels, _) =>
                Wave(levels: levels, height: 56, color: color),
          ),
        ],
      ),
    );
  }
}
