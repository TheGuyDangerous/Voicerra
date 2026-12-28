import 'package:material_ui/material_ui.dart';

class PlayButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onTap;

  const PlayButton({super.key, required this.isPlaying, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onTap,
      tooltip: isPlaying ? 'Pause' : 'Play',
      style: IconButton.styleFrom(
        fixedSize: const Size.square(64),
        backgroundColor: colors.onPrimaryContainer,
        foregroundColor: colors.primaryContainer,
      ),
      icon: Icon(
        isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
        size: 38,
      ),
    );
  }
}
