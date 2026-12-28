import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class MarksCard extends StatelessWidget {
  final List<Duration> marks;

  const MarksCard({super.key, required this.marks});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;

    return StudioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(
            'Marks',
            style: theme.textTheme.titleSmall?.copyWith(color: color),
          ),
          for (int mark = marks.length - 1; mark >= 0; mark--)
            Row(
              spacing: 16,
              children: [
                Text(
                  formatTime(marks[mark]),
                  style: theme.textTheme.titleSmall,
                ),
                Expanded(
                  child: Text(
                    'Mark ${mark + 1}',
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                Icon(Iconsax.flag, size: 18, color: color),
              ],
            ),
        ],
      ),
    );
  }
}
