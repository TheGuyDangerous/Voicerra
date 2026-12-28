import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/common/wave.dart';

class ListeningStage extends StatelessWidget {
  final ListeningController controller;
  final VoidCallback onTap;

  const ListeningStage({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    final meter = controller.microphone.meter;
    final subtitle = controller.step.label;

    return StageCard(
      onTap: onTap,
      child: ValueListenableBuilder(
        valueListenable: meter,
        builder: (context, levels, _) => Column(
          spacing: 20,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: StageText(title: 'Listening', subtitle: subtitle),
                ),
                Text(
                  formatTime(controller.time),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: color,
                    height: 1,
                  ),
                ),
              ],
            ),
            Wave(levels: levels, height: 88, color: color),
          ],
        ),
      ),
    );
  }
}
