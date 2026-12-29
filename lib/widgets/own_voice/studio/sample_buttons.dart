import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/widgets/common/button_box.dart';

class SampleButtons extends StatelessWidget {
  final OwnVoiceController controller;
  final VoidCallback onStart;

  const SampleButtons({
    super.key,
    required this.controller,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    if (controller.reading == null) {
      return ButtonBox(
        child: FilledButton.icon(
          onPressed: onStart,
          icon: const Icon(Iconsax.microphone_2_copy, size: 22),
          label: const Text('Start reading'),
        ),
      );
    }

    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: controller.stop,
            child: const Text('Start over', maxLines: 1),
          ),
        ),
        Expanded(
          child: FilledButton(
            onPressed: controller.isReading ? controller.finish : null,
            child: const Text('Finish'),
          ),
        ),
      ],
    );
  }
}
