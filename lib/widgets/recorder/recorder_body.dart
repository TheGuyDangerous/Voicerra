import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/recorder/recorder_controls.dart';
import 'package:voicerra/widgets/recorder/recorder_status.dart';
import 'package:voicerra/widgets/recorder/recorder_timer.dart';

class RecorderBody extends StatelessWidget {
  final RecorderController recorder;
  final VoidCallback onRecord;
  final VoidCallback onSave;

  const RecorderBody({
    super.key,
    required this.recorder,
    required this.onRecord,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PageHeader(
          title: 'Recorder',
          trailing: RecorderStatus(recorder: recorder),
        ),
        RecorderTimer(stopWatch: recorder.stopWatch),
        const Spacer(),
        RecorderControls(
          recorder: recorder,
          onRecord: onRecord,
          onSave: onSave,
        ),
        const Spacer(),
      ],
    );
  }
}
