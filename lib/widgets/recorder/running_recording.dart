import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/recorder/calm/calm_recorder.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/studio/studio_recorder.dart';

class RunningRecording extends StatelessWidget {
  final RecorderController recorder;
  final RecordingTexts texts;
  final RecorderActions actions;

  const RunningRecording({
    super.key,
    required this.recorder,
    required this.texts,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return ByLook(
      calm: CalmRecorder(recorder: recorder, texts: texts, actions: actions),
      studio: StudioRecorder(
        recorder: recorder,
        texts: texts,
        actions: actions,
      ),
    );
  }
}
