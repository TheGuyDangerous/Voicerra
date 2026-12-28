import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/recording/calm/calm_recording.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';
import 'package:voicerra/widgets/recording/studio/studio_recording.dart';

class RecordingView extends StatelessWidget {
  final RecordingController controller;
  final RecordingActions actions;

  const RecordingView({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => ByLook(
        calm: CalmRecording(controller: controller, actions: actions),
        studio: StudioRecording(controller: controller, actions: actions),
      ),
    );
  }
}
