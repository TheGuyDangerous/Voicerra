import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice_work.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class WorkCard extends StatelessWidget {
  final VoiceWork work;
  final VoidCallback onStop;

  const WorkCard({super.key, required this.work, required this.onStop});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                  '${work.label}, ${work.percent}',
                  style: theme.textTheme.titleMedium,
                ),
                LinearProgressIndicator(
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                  backgroundColor: theme.colorScheme.outlineVariant,
                  value: work.progress == 0 ? null : work.progress,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onStop,
            tooltip: 'Stop',
            icon: const Icon(Icons.stop_rounded, size: 28),
          ),
        ],
      ),
    );
  }
}
