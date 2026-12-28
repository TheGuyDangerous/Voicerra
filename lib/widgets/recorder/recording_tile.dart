import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/round_button.dart';
import 'package:voicerra/widgets/recorder/recording_menu.dart';

class RecordingTile extends StatelessWidget {
  final Recording recording;
  final RecordingTexts texts;
  final PlayerController player;
  final bool canPlay;

  const RecordingTile({
    super.key,
    required this.recording,
    required this.texts,
    required this.player,
    required this.canPlay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPlaying = player.playingPath == recording.file.path;
    final details = [
      if (isPlaying) formatDuration(player.duration),
      formatFileSize(recording.bytes),
      formatRecordedAt(recording.recordedAt, DateTime.now()),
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
                  () => player.toggle(recording.file),
                  onError: 'This recording could not be played.',
                )
              : null,
        ),
        title: Text(
          recording.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium,
        ),
        subtitle: Text(
          '${details.join('  ·  ')}\n${recordingTextLabel(texts, recording)}',
          style: theme.textTheme.titleSmall,
        ),
        trailing: RecordingMenu(
          recording: recording,
          texts: texts,
          player: player,
        ),
      ),
    );
  }
}
