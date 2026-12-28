import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/made_audio/seek_wave.dart';
import 'package:voicerra/widgets/made_audio/studio/studio_player_buttons.dart';

class RecordingStage extends StatelessWidget {
  final AudioPlayerController player;
  final List<Duration> marks;
  final VoidCallback onTrim;

  const RecordingStage({
    super.key,
    required this.player,
    required this.marks,
    required this.onTrim,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: ListenableBuilder(
        listenable: player,
        builder: (context, _) => Column(
          spacing: 16,
          children: [
            SeekWave(
              player: player,
              height: 76,
              marks: marks,
              color: color,
              restColor: color.withValues(alpha: 0.4),
              style: theme.textTheme.titleSmall?.copyWith(color: color),
            ),
            StudioPlayerButtons(
              player: player,
              last: IconButton(
                onPressed: onTrim,
                tooltip: 'Trim',
                icon: const Icon(Iconsax.scissor_1_copy),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
