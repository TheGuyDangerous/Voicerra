import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/round_button.dart';

class RecorderControls extends StatelessWidget {
  final RecorderController recorder;
  final VoidCallback onRecord;
  final VoidCallback onSave;

  const RecorderControls({
    super.key,
    required this.recorder,
    required this.onRecord,
    required this.onSave,
  });

  void _pressMain(BuildContext context) {
    if (recorder.isRecording) {
      recorder.pause();
    } else if (recorder.isPaused) {
      attempt(
        context,
        recorder.resume,
        onError: 'The recording could not go on.',
      );
    } else {
      onRecord();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: recorder,
      builder: (context, _) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Visibility(
            visible: recorder.isPaused,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: IconButton(
              onPressed: () => attempt(
                context,
                recorder.cancel,
                onError: 'The recording could not be discarded.',
              ),
              tooltip: 'Discard',
              icon: const Icon(Icons.close),
            ),
          ),
          RoundButton(
            icon: recorder.isRecording
                ? Icons.pause
                : Icons.fiber_manual_record,
            color: recorder.isRecording ? Colors.red : Colors.green,
            tooltip: recorder.isRecording ? 'Pause' : 'Record',
            onPressed: () => _pressMain(context),
          ),
          Visibility(
            visible: recorder.isPaused,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: IconButton(
              onPressed: onSave,
              tooltip: 'Save',
              icon: const Icon(Icons.check),
            ),
          ),
        ],
      ),
    );
  }
}
