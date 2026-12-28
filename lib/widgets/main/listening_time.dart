import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/utils/format.dart';

class ListeningTime extends StatelessWidget {
  final ListeningController controller;
  final Color color;

  const ListeningTime({
    super.key,
    required this.controller,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ValueListenableBuilder(
      valueListenable: controller.microphone.meter,
      builder: (_, _, _) => Text(
        formatTime(controller.time),
        style: theme.textTheme.titleSmall?.copyWith(color: color),
      ),
    );
  }
}
