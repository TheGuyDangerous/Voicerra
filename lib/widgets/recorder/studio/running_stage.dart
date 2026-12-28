import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/recorder/recording_time.dart';

class RunningStage extends StatelessWidget {
  final RecorderController recorder;
  final VoidCallback onTap;

  const RunningStage({super.key, required this.recorder, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return Semantics(
      button: true,
      child: StageCard(
        onTap: onTap,
        child: Row(
          spacing: 16,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  StageText(title: recorder.isPaused ? 'Paused' : 'Recording'),
                  RecordingTime(
                    recorder: recorder,
                    style: theme.textTheme.titleMedium?.copyWith(color: color),
                  ),
                ],
              ),
            ),
            const IconDisc(icon: FluentIcons.record_12_regular, isBright: true),
          ],
        ),
      ),
    );
  }
}
