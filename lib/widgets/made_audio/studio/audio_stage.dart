import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/made_audio/seek_wave.dart';
import 'package:voicerra/widgets/made_audio/studio/studio_player_buttons.dart';
import 'package:voicerra/widgets/voice/voice_print.dart';

class AudioStage extends StatelessWidget {
  final MadeAudio audio;
  final AudioPlayerController player;
  final VoidCallback onDelete;

  const AudioStage({
    super.key,
    required this.audio,
    required this.player,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: Column(
        spacing: 20,
        children: [
          Row(
            spacing: 16,
            children: [
              VoicePrint(id: audio.voiceId, size: 72, isBright: true),
              Expanded(
                child: StageText(
                  title: audio.title,
                  subtitle: 'Read by ${audio.voiceName}',
                ),
              ),
            ],
          ),
          ListenableBuilder(
            listenable: player,
            builder: (context, _) => Column(
              spacing: 16,
              children: [
                SeekWave(
                  player: player,
                  height: 72,
                  color: color,
                  restColor: color.withValues(alpha: 0.4),
                  style: theme.textTheme.titleSmall?.copyWith(color: color),
                ),
                StudioPlayerButtons(
                  player: player,
                  last: IconButton(
                    onPressed: onDelete,
                    tooltip: 'Delete',
                    icon: const Icon(Iconsax.trash_copy),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
