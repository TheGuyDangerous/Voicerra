import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/made_audio/calm/player_button.dart';
import 'package:voicerra/widgets/made_audio/speed_label.dart';

class CalmPlayerButtons extends StatelessWidget {
  final AudioPlayerController player;
  final VoidCallback onDelete;

  const CalmPlayerButtons({
    super.key,
    required this.player,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        PlayerButton(
          tooltip: 'Speed',
          alignment: Alignment.centerLeft,
          onTap: player.changeSpeed,
          child: Text(
            speedLabel(player.speed),
            style: theme.textTheme.titleMedium,
          ),
        ),
        PlayerButton(
          tooltip: 'Back 10 seconds',
          onTap: () => player.moveBy(-10),
          child: const Icon(Icons.replay_10, size: 28),
        ),
        PlayerButton(
          tooltip: player.isPlaying ? 'Pause' : 'Play',
          onTap: () => attempt(
            context,
            player.toggle,
            onError: 'This audio could not be played.',
          ),
          child: Icon(
            player.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
            size: 48,
            color: theme.colorScheme.primary,
          ),
        ),
        PlayerButton(
          tooltip: 'Forward 10 seconds',
          onTap: () => player.moveBy(10),
          child: const Icon(Icons.forward_10, size: 28),
        ),
        PlayerButton(
          tooltip: 'Delete',
          alignment: Alignment.centerRight,
          onTap: onDelete,
          child: const Icon(Iconsax.trash_copy, size: 24),
        ),
      ],
    );
  }
}
