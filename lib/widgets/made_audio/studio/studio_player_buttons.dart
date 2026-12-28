import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/made_audio/speed_label.dart';
import 'package:voicerra/widgets/made_audio/studio/play_button.dart';

class StudioPlayerButtons extends StatelessWidget {
  final AudioPlayerController player;
  final VoidCallback onDelete;

  const StudioPlayerButtons({
    super.key,
    required this.player,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return IconTheme.merge(
      data: IconThemeData(color: color, size: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: player.changeSpeed,
            tooltip: 'Speed',
            icon: Text(
              speedLabel(player.speed),
              textScaler: TextScaler.noScaling,
              style: theme.textTheme.headlineSmall?.copyWith(color: color),
            ),
          ),
          IconButton(
            onPressed: () => player.moveBy(-10),
            tooltip: 'Back 10 seconds',
            icon: const Icon(Iconsax.backward_10_seconds_copy),
          ),
          PlayButton(
            isPlaying: player.isPlaying,
            onTap: () => attempt(
              context,
              player.toggle,
              onError: 'This audio could not be played.',
            ),
          ),
          IconButton(
            onPressed: () => player.moveBy(10),
            tooltip: 'Forward 10 seconds',
            icon: const Icon(Iconsax.forward_10_seconds_copy),
          ),
          IconButton(
            onPressed: onDelete,
            tooltip: 'Delete',
            icon: const Icon(Iconsax.trash_copy),
          ),
        ],
      ),
    );
  }
}
