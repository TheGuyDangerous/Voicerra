import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/consent_text.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/calm/word_switch.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/read_text.dart';
import 'package:voicerra/widgets/own_voice/calm/own_voice_dock.dart';
import 'package:voicerra/widgets/own_voice/calm/sample_check.dart';
import 'package:voicerra/widgets/own_voice/sample_button.dart';

class CalmOwnVoice extends StatelessWidget {
  final OwnVoiceController controller;
  final VoidCallback onStart;

  const CalmOwnVoice({
    super.key,
    required this.controller,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reading = controller.reading;

    return PageFrame(
      title: 'Your voice',
      button: SampleButton(controller: controller, onStart: onStart),
      dock: OwnVoiceDock(controller: controller, onStart: onStart),
      children: [
        const SentenceLine(text: 'Read this aloud'),
        if (reading == null)
          WordSwitch(
            words: [for (final text in ConsentText.values) text.label],
            selected: controller.text.label,
            onSelected: (label) =>
                controller.choose(ConsentText.withLabel(label)),
          ),
        const SizedBox(height: 16),
        ReadText(
          text: controller.sentence,
          letters:
              controller.reading?.lettersRead ?? controller.sentence.length,
          style: theme.textTheme.headlineMedium,
          restColor: theme.colorScheme.outline,
        ),
        const SizedBox(height: 24),
        SampleCheck(
          text: 'The room is quiet',
          isGood: reading?.quality.isQuietRoom ?? false,
        ),
        SampleCheck(
          text: 'You are loud enough',
          isGood: reading?.quality.isLoud ?? false,
        ),
        SampleCheck(
          text: 'Every word is heard',
          isGood: reading?.said.isEnough ?? false,
        ),
        const SizedBox(height: 16),
        Text(
          'Reading it yourself is your consent. A voice cannot be made from '
          'a file.',
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}
