import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/calm/sound_line.dart';

class ListeningDock extends StatelessWidget {
  final ListeningController controller;
  final VoidCallback onTap;

  const ListeningDock({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isOn = controller.isOn;
    final step = controller.step;
    final meter = controller.microphone.meter;

    return ValueListenableBuilder(
      valueListenable: meter,
      builder: (context, levels, _) => SoundLine(
        icon: isOn ? Icons.stop_rounded : Iconsax.microphone_copy,
        tooltip: isOn ? 'Stop' : 'Listen',
        label: step == ListeningStep.listening
            ? formatTime(controller.time)
            : step.label,
        levels: levels,
        progress: isOn ? 1 : 0,
        onTap: onTap,
      ),
    );
  }
}
