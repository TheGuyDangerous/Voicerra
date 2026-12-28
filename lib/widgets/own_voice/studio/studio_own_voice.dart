import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/consent_text.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/studio/choice_switch.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/own_voice/sample_button.dart';
import 'package:voicerra/widgets/own_voice/studio/read_aloud_stage.dart';
import 'package:voicerra/widgets/own_voice/studio/sample_buttons.dart';
import 'package:voicerra/widgets/own_voice/studio/sample_checks.dart';
import 'package:voicerra/widgets/own_voice/studio/sample_length.dart';

class StudioOwnVoice extends StatelessWidget {
  final OwnVoiceController controller;
  final VoidCallback onStart;

  const StudioOwnVoice({
    super.key,
    required this.controller,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final isReady = controller.reading == null;

    return PageFrame(
      title: 'Your voice',
      button: SampleButton(controller: controller, onStart: onStart),
      children: [
        ReadAloudStage(controller: controller),
        if (isReady)
          ChoiceSwitch(
            choices: [for (final text in ConsentText.values) text.label],
            selected: controller.text.label,
            onSelected: (label) =>
                controller.choose(ConsentText.withLabel(label)),
          )
        else ...[
          SampleLength(meter: controller.microphone.meter),
          SampleChecks(quality: controller.reading!.quality),
        ],
        SampleButtons(controller: controller, onStart: onStart),
        const LineCard(
          leading: IconDisc(icon: Iconsax.lock_1_copy),
          title: 'Only you can say yes',
          subtitle:
              'Reading it aloud is your consent. '
              'The sample never leaves this device.',
        ),
      ],
    );
  }
}
