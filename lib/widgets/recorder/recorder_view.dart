import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_finder.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/split/entry_hint.dart';
import 'package:voicerra/widgets/common/split/split_page.dart';
import 'package:voicerra/widgets/recorder/calm/calm_recordings.dart';
import 'package:voicerra/widgets/recorder/empty/empty_recorder.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/running_recording.dart';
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
      listenable: Listenable.merge([recorder, finder]),
      builder: (context, _) {
        final isRecording = !recorder.isIdle;
        if (!isRecording && finder.isEmpty) {
          return EmptyRecorder(onRecord: actions.onRecord);
        }
        return SplitPage(
          hint: const EntryHint(
            icon: Iconsax.sound_copy,
            text: 'Choose a recording to open it here.',
          ),
          list: ByLook(
            calm: CalmRecordings(
              finder: finder,
              texts: texts,
              actions: actions,
              recorder: recorder,
            ),
            studio: StudioRecordings(
              finder: finder,
              texts: texts,
              actions: actions,
              recorder: recorder,
            ),
          ),
          main: isRecording
              ? ListenableBuilder(
                  listenable: texts,
                  builder: (_, _) => RunningRecording(
                    recorder: recorder,
                    texts: texts,
                    actions: actions,
                  ),
                )
              : null,
        );
      },
    );
  }
}
