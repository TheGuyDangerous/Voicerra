import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/recorder_title.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/stop_button.dart';
import 'package:voicerra/widgets/recorder/studio/marks_card.dart';
import 'package:voicerra/widgets/recorder/studio/recorder_desk.dart';
import 'package:voicerra/widgets/recorder/studio/recorder_stage.dart';
import 'package:voicerra/widgets/recorder/studio/recording_card.dart';
import 'package:voicerra/widgets/recorder/text_promise.dart';

class StudioRecorder extends StatelessWidget {
  final RecorderController recorder;
  final RecordingTexts texts;
  final RecorderActions actions;

  const StudioRecorder({
    super.key,
    required this.recorder,
    required this.texts,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final last = isWide ? null : texts.library.recordings.firstOrNull;

    return PageFrame(
      title: recorderTitle(context),
      button: StopButton(onTap: actions.onSave),
      children: [
        RecorderStage(recorder: recorder),
        RecorderDesk(isPaused: recorder.isPaused, actions: actions),
        if (recorder.marks.isNotEmpty) MarksCard(marks: recorder.marks),
        const SectionTitle(text: 'After you stop'),
        TextPromise(texts: texts, style: theme.textTheme.titleSmall),
        if (last != null) const SectionTitle(text: 'Before this'),
        if (last != null)
          RecordingCard(
            recording: last,
            texts: texts,
            onTap: () => actions.onOpen(last),
          ),
      ],
    );
  }
}
