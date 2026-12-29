import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/split/aside_page.dart';
import 'package:voicerra/widgets/voice/made_shelf.dart';
import 'package:voicerra/widgets/voice/studio/script_stage.dart';
import 'package:voicerra/widgets/voice/studio/voice_card.dart';
import 'package:voicerra/widgets/voice/studio/voice_ways.dart';
import 'package:voicerra/widgets/voice/studio/work_card.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class StudioVoice extends StatelessWidget {
  final VoiceController controller;
  final VoiceActions actions;

  const StudioVoice({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final hasAside = AsidePage.hasAside(context);
    final work = controller.work;

    return PageFrame(
      title: 'Voice',
      button: hasAside
          ? SizedBox(height: HeaderButton.size)
          : HeaderButton(
              icon: Iconsax.music_library_2_copy,
              tooltip: 'Made audio',
              onTap: actions.onAllMade,
            ),
      children: [
        ScriptStage(text: controller.text, actions: actions),
        VoiceCard(voice: controller.choice.value, onTap: actions.onVoice),
        if (work == null)
          ButtonBox(
            child: FilledButton.icon(
              onPressed: actions.onMake,
              icon: const Icon(Iconsax.sound_copy, size: 22),
              label: const Text('Make the audio'),
            ),
          )
        else
          WorkCard(work: work, actions: actions),
        VoiceWays(actions: actions),
        if (!hasAside) MadeShelf(made: controller.made, actions: actions),
      ],
    );
  }
}
