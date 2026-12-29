import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/recorder_title.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/recorder/calm/mark_row.dart';
import 'package:voicerra/widgets/recorder/calm/recorder_dock.dart';
import 'package:voicerra/widgets/recorder/live_wave.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/recording_state.dart';
import 'package:voicerra/widgets/recorder/recording_time.dart';
import 'package:voicerra/widgets/recorder/stop_button.dart';
import 'package:voicerra/widgets/recorder/text_promise.dart';

class CalmRecorder extends StatelessWidget {
  final RecorderController recorder;
  final RecordingTexts texts;
  final RecorderActions actions;

  const CalmRecorder({
    super.key,
    required this.recorder,
    required this.texts,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final marks = recorder.marks;

    return PageFrame(
      title: recorderTitle(context),
      button: StopButton(onTap: actions.onSave),
      dock: RecorderDock(isPaused: recorder.isPaused, actions: actions),
      children: [
        RecordingTime(recorder: recorder, style: theme.textTheme.displayLarge),
        const SizedBox(height: 12),
        RecordingState(recorder: recorder, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 28),
        LiveWave(recorder: recorder, height: 140, hasMarksBelow: true),
        const SizedBox(height: 12),
        if (marks.isNotEmpty) const SectionTitle(text: 'Marks'),
        for (int mark = marks.length - 1; mark >= 0; mark--)
          MarkRow(number: mark + 1, time: marks[mark]),
        const SectionTitle(text: 'After you stop'),
        TextPromise(texts: texts, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
