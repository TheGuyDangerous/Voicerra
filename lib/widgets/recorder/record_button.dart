import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/header_button.dart';

class RecordButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool isRecording;

  const RecordButton({
    super.key,
    required this.onTap,
    this.isRecording = false,
  });

  @override
  Widget build(BuildContext context) {
    return HeaderButton(
      icon: FluentIcons.record_12_regular,
      tooltip: isRecording ? 'Show the recording' : 'Start recording',
      isMainAction: !isRecording,
      isActive: !isRecording,
      onTap: onTap,
    );
  }
}
