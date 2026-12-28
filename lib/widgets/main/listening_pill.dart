import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/main/listening_time.dart';

class ListeningPill extends StatelessWidget {
  final ListeningController controller;
  final VoidCallback onTap;

  const ListeningPill({
    super.key,
    required this.controller,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return Material(
      color: theme.colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 70,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Icon(
                Iconsax.microphone_copy,
                size: 24,
                color: color,
                semanticLabel: 'Still listening',
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: ListeningTime(controller: controller, color: color),
              ),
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
    );
  }
}
