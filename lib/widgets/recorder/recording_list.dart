import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/recorder/recording_tile.dart';

class RecordingList extends StatelessWidget {
  final RecordingTexts texts;
  final PlayerController player;
  final RecorderController recorder;

  const RecordingList({
    super.key,
    required this.texts,
    required this.player,
    required this.recorder,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final library = texts.library;

    return ListenableBuilder(
      listenable: Listenable.merge([player, recorder, library, texts]),
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          const SectionTitle(text: 'Recordings'),
          if (library.recordings.isEmpty)
            Text('No recordings', style: theme.textTheme.titleSmall),
          for (final recording in library.recordings)
            RecordingTile(
              key: ValueKey(recording.name),
              recording: recording,
              texts: texts,
              player: player,
              canPlay: recorder.isIdle,
            ),
        ],
      ),
    );
  }
}
