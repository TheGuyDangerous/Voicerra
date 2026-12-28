import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/voice/calm/letter_input.dart';
import 'package:voicerra/widgets/voice/calm/voice_dock.dart';
import 'package:voicerra/widgets/voice/calm/voice_rows.dart';
import 'package:voicerra/widgets/voice/made_shelf.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class CalmVoice extends StatelessWidget {
  final VoiceController controller;
  final VoiceActions actions;

  const CalmVoice({super.key, required this.controller, required this.actions});

  @override
  Widget build(BuildContext context) {
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final work = controller.work;
    final isWorking = work != null;

    return PageFrame(
      title: 'Voice',
      button: HeaderButton(
        icon: isWorking ? Icons.stop_rounded : Iconsax.volume_high_copy,
        tooltip: isWorking ? 'Stop' : 'Read it aloud',
        onTap: isWorking ? actions.onStop : actions.onMake,
      ),
      dock: VoiceDock(work: work, actions: actions),
      children: [
        const SentenceLine(text: 'Read it as'),
        SentenceLine(
          text: controller.choice.value.name,
          onTap: actions.onVoice,
        ),
        const SizedBox(height: 20),
        LetterInput(text: controller.text, onLanguage: actions.onLanguage),
        const SizedBox(height: 12),
        VoiceRows(actions: actions),
        if (!isWide) MadeShelf(made: controller.made, actions: actions),
      ],
    );
  }
}
