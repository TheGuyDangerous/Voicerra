import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/format.dart';

class RecordingState extends StatelessWidget {
  final RecorderController recorder;
  final TextStyle? style;

  const RecordingState({
    super.key,
    required this.recorder,
    required this.style,
  });

  String get _words {
    if (recorder.isInterrupted) return 'The device paused it. Tap Continue.';
    const bytesInSecond = RecordingsService.sampleRate * 2;
    final size = formatFileSize(recorder.time.inSeconds * bytesInSecond);
    return recorder.isPaused ? 'Paused, $size' : 'High quality, $size';
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: recorder.stopWatch.secondTime,
      builder: (context, _) => Text(_words, style: style),
    );
  }
}
