import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice_work.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class WorkCard extends StatelessWidget {
  final VoiceWork work;
  final VoiceActions actions;

  const WorkCard({super.key, required this.work, required this.actions});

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
                Text(work.text, style: theme.textTheme.titleMedium),
                LinearProgressIndicator(
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                  backgroundColor: theme.colorScheme.outlineVariant,
                  value: work.progress == 0 ? null : work.progress,
                ),
              ],
            ),
          ),
          if (work.isReading)
            IconButton(
              onPressed: actions.onPause,
              tooltip: work.isPaused ? 'Play' : 'Pause',
              icon: Icon(
                work.isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                size: 28,
              ),
            ),
          IconButton(
            onPressed: actions.onStop,
            tooltip: 'Stop',
            icon: const Icon(Icons.stop_rounded, size: 28),
          ),
        ],
      ),
    );
  }
}
