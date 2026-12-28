import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';

class MarkRow extends StatelessWidget {
  final int number;
  final Duration time;

  const MarkRow({super.key, required this.number, required this.time});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        spacing: 16,
        children: [
          Text(
            formatTime(time),
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          Text('Mark $number', style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}
