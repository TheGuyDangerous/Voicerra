import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_finder.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/recording_days.dart';
import 'package:voicerra/widgets/common/nothing_found.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/studio/empty_card.dart';
import 'package:voicerra/widgets/recorder/record_button.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/studio/new_recording_stage.dart';
import 'package:voicerra/widgets/recorder/studio/recording_card.dart';
import 'package:voicerra/widgets/recorder/studio/running_stage.dart';

class StudioRecordings extends StatelessWidget {
  final RecordingFinder finder;
  final RecordingTexts texts;
  final RecorderActions actions;
  final RecorderController recorder;

  const StudioRecordings({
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
      children: [
        if (isRecording)
          RunningStage(recorder: recorder, onTap: actions.onRecord)
        else
          NewRecordingStage(texts: texts, onTap: actions.onRecord),
        if (finder.isEmpty)
          const EmptyCard(
            icon: Iconsax.microphone_2_copy,
            title: 'No recordings yet',
            text: 'Record a talk, a lesson or an idea.\nYou get its text too.',
          )
        else
          SearchField(
            hint: 'Search titles and words',
            controller: finder.field,
            onChanged: finder.look,
          ),
        if (finder.isReady && !finder.isEmpty && found.isEmpty)
          const NothingFound(text: 'No recording has these words.'),
        for (final MapEntry(key: day, value: recordings) in days.entries) ...[
          SectionTitle(text: day),
          for (final recording in recordings)
            RecordingCard(
              recording: recording,
              texts: texts,
              onTap: () => actions.onOpen(recording),
            ),
        ],
      ],
    );
  }
}
