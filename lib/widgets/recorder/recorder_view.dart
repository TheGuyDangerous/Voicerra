import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_finder.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/recorder/calm/calm_recorder.dart';
import 'package:voicerra/widgets/recorder/calm/calm_recordings.dart';
import 'package:voicerra/widgets/recorder/empty/empty_recorder.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/studio/studio_recorder.dart';
import 'package:voicerra/widgets/recorder/studio/studio_recordings.dart';

class RecorderView extends StatelessWidget {
  final RecorderController recorder;
  final RecordingFinder finder;
  final RecordingTexts texts;
  final RecorderActions actions;

  const RecorderView({
    super.key,
    required this.recorder,
    required this.finder,
    required this.texts,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([recorder, finder, texts]),
      builder: (context, _) {
        if (recorder.isIdle && finder.isEmpty) {
          return EmptyRecorder(onRecord: actions.onRecord);
        }
        if (recorder.isIdle) {
          return ByLook(
            calm: CalmRecordings(
              finder: finder,
              texts: texts,
              actions: actions,
            ),
            studio: StudioRecordings(
              finder: finder,
              texts: texts,
              actions: actions,
            ),
          );
        }
        return ByLook(
          calm: CalmRecorder(
            recorder: recorder,
            texts: texts,
            actions: actions,
          ),
          studio: StudioRecorder(
            recorder: recorder,
            texts: texts,
            actions: actions,
          ),
        );
      },
    );
  }
}
