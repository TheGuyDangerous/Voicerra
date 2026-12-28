import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/made_audio/calm/calm_player_buttons.dart';
import 'package:voicerra/widgets/made_audio/seek_wave.dart';

class AudioDock extends StatelessWidget {
  final AudioPlayerController player;
  final List<Duration> marks;
  final Widget last;

  const AudioDock({
    super.key,
    required this.player,
    required this.last,
    this.marks = const [],
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Look.calm.pageEdge,
        vertical: 8,
      ),
      child: ListenableBuilder(
        listenable: player,
        builder: (context, _) => Column(
          children: [
            SeekWave(
              player: player,
              height: 52,
              marks: marks,
              hasMarksBelow: true,
              style: theme.textTheme.bodySmall,
            ),
            CalmPlayerButtons(player: player, last: last),
          ],
        ),
      ),
    );
  }
}
