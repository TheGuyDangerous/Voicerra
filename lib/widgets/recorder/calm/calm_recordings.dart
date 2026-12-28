import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_finder.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/recording_days.dart';
import 'package:voicerra/widgets/common/calm/empty_words.dart';
import 'package:voicerra/widgets/common/calm/sound_line.dart';
import 'package:voicerra/widgets/common/nothing_found.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/recorder/calm/recording_row.dart';
import 'package:voicerra/widgets/recorder/calm/running_line.dart';
import 'package:voicerra/widgets/recorder/record_button.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';

class CalmRecordings extends StatelessWidget {
  final RecordingFinder finder;
  final RecordingTexts texts;
  final RecorderActions actions;
  final RecorderController recorder;

  const CalmRecordings({
    super.key,
    required this.finder,
    required this.texts,
    required this.actions,
    required this.recorder,
  });

  @override
  Widget build(BuildContext context) {
    final isRecording = !recorder.isIdle;
    final found = finder.recordings;
    final days = recordingDays(found, DateTime.now());

    return PageFrame(
      title: 'Recorder',
      button: RecordButton(onTap: actions.onRecord, isRecording: isRecording),
      dock: isRecording
          ? RunningLine(recorder: recorder, onTap: actions.onRecord)
          : SoundLine(
              icon: Icons.radio_button_checked,
              tooltip: 'Record',
              label: 'Tap to record',
              levels: const [0],
              progress: 0,
              onTap: actions.onRecord,
            ),
      children: [
        if (finder.isEmpty)
          const EmptyWords(
            title: 'Nothing\nrecorded\nyet',
            text: 'Record a talk, a lesson or an idea. You get its text too.',
          )
        else
          SearchField(
            hint: 'Search in every word',
            controller: finder.field,
            onChanged: finder.look,
          ),
        if (finder.isReady && !finder.isEmpty && found.isEmpty)
          const NothingFound(text: 'No recording has these words.'),
        for (final MapEntry(key: day, value: recordings) in days.entries) ...[
          SectionTitle(text: day),
          for (final recording in recordings)
            RecordingRow(
              recording: recording,
              texts: texts,
              onTap: () => actions.onOpen(recording),
            ),
        ],
      ],
    );
  }
}
