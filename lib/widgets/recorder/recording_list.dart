import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/recorder/recording_tile.dart';

class RecordingList extends StatelessWidget {
  final List<File> recordings;
  final PlayerController player;
  final RecorderController recorder;
  final VoidCallback onChanged;

  const RecordingList({
    super.key,
    required this.recordings,
    required this.player,
    required this.recorder,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: Listenable.merge([player, recorder]),
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const SectionTitle(text: 'Recordings'),
          if (recordings.isEmpty)
            Text('No recordings', style: theme.textTheme.titleSmall),
          for (final recording in recordings)
            RecordingTile(
              key: ValueKey(recording.path),
              recording: recording,
              player: player,
              canPlay: recorder.isIdle,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }
}
