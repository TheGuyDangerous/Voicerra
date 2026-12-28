import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/widgets/common/wave.dart';

class LiveWave extends StatelessWidget {
  static const int _shownMilliseconds = 6000;

  final RecorderController recorder;
  final double height;
  final bool hasMarksBelow;
  final Color? color;

  const LiveWave({
    super.key,
    required this.recorder,
    required this.height,
    this.hasMarksBelow = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: recorder.meter,
      builder: (context, levels, _) {
        final now = recorder.time;
        final places = recorder.marks.map(
          (mark) => 1 - (now - mark).inMilliseconds / _shownMilliseconds,
        );
        return Wave(
          levels: levels,
          height: height,
          color: color,
          marks: places.where((place) => place > 0).toList(),
          hasMarksBelow: hasMarksBelow,
        );
      },
    );
  }
}
