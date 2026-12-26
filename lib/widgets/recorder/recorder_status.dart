import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/widgets/common/header_box.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

class RecorderStatus extends StatelessWidget {
  final RecorderController recorder;

  const RecorderStatus({super.key, required this.recorder});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HeaderBox(
      child: ListenableBuilder(
        listenable: recorder,
        builder: (context, _) {
          if (recorder.isRecording) return const ListeningWave();
          return Icon(
            FluentIcons.record_12_regular,
            size: 36,
            color: theme.colorScheme.onSurface,
          );
        },
      ),
    );
  }
}
