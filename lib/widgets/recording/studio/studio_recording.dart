import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/made_audio/share_button.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';
import 'package:voicerra/widgets/recording/recording_line.dart';
import 'package:voicerra/widgets/recording/studio/recording_stage.dart';
import 'package:voicerra/widgets/recording/text/recording_text.dart';

class StudioRecording extends StatelessWidget {
  final RecordingController controller;
  final RecordingActions actions;

  const StudioRecording({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: controller.recording.title,
      button: ShareButton(onTap: actions.onShare),
      sliver: RecordingText(controller: controller, actions: actions),
      children: [
        RecordingStage(
          player: controller.player,
          marks: controller.recording.marks,
          onTrim: actions.onTrim,
        ),
        RecordingLine(
          recording: controller.recording,
          actions: actions,
          hasText: controller.pieces.isNotEmpty,
        ),
      ],
    );
  }
}
