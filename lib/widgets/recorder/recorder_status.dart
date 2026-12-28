import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class RecorderStatus extends StatelessWidget {
  final RecorderController recorder;
  final VoidCallback onRecord;
  final VoidCallback onSave;

  const RecorderStatus({
    super.key,
    required this.recorder,
    required this.onRecord,
    required this.onSave,
  });

  void _stop() {
    recorder.pause();
    onSave();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: recorder,
      builder: (context, _) => HeaderButton(
        icon: recorder.isIdle
            ? FluentIcons.record_12_regular
            : Icons.stop_rounded,
        tooltip: recorder.isIdle ? 'Start recording' : 'Stop and save',
        isActive: !recorder.isIdle,
        onTap: recorder.isIdle ? onRecord : _stop,
      ),
    );
  }
}
