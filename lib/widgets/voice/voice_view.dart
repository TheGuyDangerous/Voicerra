import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/voice/calm/calm_voice.dart';
import 'package:voicerra/widgets/voice/stay_while_making.dart';
import 'package:voicerra/widgets/voice/studio/studio_voice.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';
import 'package:voicerra/widgets/voice/voice_aside.dart';

class VoiceView extends StatelessWidget {
  final VoiceController controller;
  final VoiceActions actions;

  const VoiceView({super.key, required this.controller, required this.actions});

  @override
  Widget build(BuildContext context) {
    return StayWhileMaking(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => VoiceAside(
          made: controller.made,
          actions: actions,
          page: ByLook(
            calm: CalmVoice(controller: controller, actions: actions),
            studio: StudioVoice(controller: controller, actions: actions),
          ),
        ),
      ),
    );
  }
}
