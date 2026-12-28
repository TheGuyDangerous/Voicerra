import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/calm/sound_line.dart';

class RunningLine extends StatelessWidget {
  final RecorderController recorder;
  final VoidCallback onTap;

  const RunningLine({super.key, required this.recorder, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final step = recorder.isPaused ? 'Paused' : 'Recording';

    return ValueListenableBuilder(
      valueListenable: recorder.meter,
      builder: (context, levels, _) => SoundLine(
        icon: Icons.radio_button_checked,
        tooltip: 'Show the recording',
        label: '$step ${formatTime(recorder.time)}',
        levels: levels,
        onTap: onTap,
      ),
    );
  }
}
