import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class SampleButton extends StatelessWidget {
  final OwnVoiceController controller;
  final VoidCallback onStart;

  const SampleButton({
    super.key,
    required this.controller,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final isReady = controller.reading == null;

    return HeaderButton(
      icon: isReady ? Iconsax.microphone_2_copy : Icons.stop_rounded,
      tooltip: isReady ? 'Start reading' : 'Finish',
      isActive: controller.isReading,
      onTap: isReady ? onStart : controller.finish,
    );
  }
}
