import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/utils/format.dart';

class RecordingTime extends StatelessWidget {
  final RecorderController recorder;
  final TextStyle? style;

  const RecordingTime({super.key, required this.recorder, required this.style});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: StreamBuilder(
        stream: recorder.stopWatch.secondTime,
        builder: (context, _) => Text(formatTime(recorder.time), style: style),
      ),
    );
  }
}
