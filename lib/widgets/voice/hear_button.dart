import 'package:material_ui/material_ui.dart';

class HearButton extends StatelessWidget {
  final String name;
  final bool isLoading;
  final bool isPlaying;
  final VoidCallback onTap;

  const HearButton({
    super.key,
    required this.name,
    required this.isLoading,
    required this.isPlaying,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox.square(
        dimension: 48,
        child: Padding(
          padding: EdgeInsets.all(13),
          child: CircularProgressIndicator(strokeWidth: 2.5),
        ),
      );
    }

    return IconButton(
      onPressed: onTap,
      tooltip: isPlaying ? 'Stop $name' : 'Hear $name',
      icon: Icon(
        isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
        size: 28,
      ),
    );
  }
}
