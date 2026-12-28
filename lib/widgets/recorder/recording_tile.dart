import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/round_button.dart';
import 'package:voicerra/widgets/recorder/recording_menu.dart';

class RecordingTile extends StatelessWidget {
  final File recording;
  final PlayerController player;
  final bool canPlay;
  final VoidCallback onChanged;

  const RecordingTile({
    super.key,
    required this.recording,
    required this.player,
    required this.canPlay,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPlaying = player.playingPath == recording.path;
    final stat = recording.statSync();
    final details = [
      if (isPlaying) formatDuration(player.duration),
      formatFileSize(stat.size),
      formatRecordedAt(stat.modified, DateTime.now()),
    ];

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
        leading: RoundButton(
          size: 48,
          icon: isPlaying ? Icons.stop : Icons.play_arrow,
          tooltip: isPlaying ? 'Stop' : 'Play',
          onPressed: canPlay
              ? () => attempt(
                  context,
                  () => player.toggle(recording),
                  onError: 'This recording could not be played.',
                )
              : null,
        ),
        title: Text(
          p.basenameWithoutExtension(recording.path),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium,
        ),
        subtitle: Text(
          details.join('  ·  '),
          style: theme.textTheme.titleSmall,
        ),
        trailing: RecordingMenu(
          recording: recording,
          player: player,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
