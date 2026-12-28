import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/main/listening_time.dart';

class ListeningLine extends StatelessWidget {
  final ListeningController controller;
  final VoidCallback onTap;

  const ListeningLine({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;
    final style = theme.textTheme.titleSmall?.copyWith(color: color);
    final isPaused = controller.step == ListeningStep.paused;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Material(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 4),
            child: Row(
              spacing: 12,
              children: [
                Icon(Iconsax.microphone_copy, size: 22, color: color),
                Expanded(
                  child: Text(
                    isPaused ? controller.step.label : 'Still listening',
                    style: style,
                  ),
                ),
                ListeningTime(controller: controller, color: color),
                IconButton(
                  onPressed: controller.stop,
                  tooltip: 'Stop listening',
                  color: color,
                  icon: const Icon(Icons.stop_rounded, size: 28),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
