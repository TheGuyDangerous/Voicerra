import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/calm/sound_line.dart';

class OwnVoiceDock extends StatelessWidget {
  final OwnVoiceController controller;
  final VoidCallback onStart;

  const OwnVoiceDock({
    super.key,
    required this.controller,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final meter = controller.microphone.meter;
    final isReady = controller.reading == null;

    return ValueListenableBuilder(
      valueListenable: meter,
      builder: (context, levels, _) => SoundLine(
        icon: isReady ? Iconsax.microphone_2_copy : Iconsax.refresh_copy,
        tooltip: isReady ? 'Start reading' : 'Start over',
        label: switch (controller) {
          OwnVoiceController(isChecking: true) => 'Checking the words',
          OwnVoiceController(isReading: true) => formatTime(meter.time),
          _ => 'Tap and read',
        },
        levels: levels,
        progress: isReady ? 0 : 1,
        onTap: isReady ? onStart : controller.stop,
      ),
    );
  }
}
