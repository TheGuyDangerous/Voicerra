import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

class TranscribeProgress extends StatelessWidget {
  final double progress;
  final VoidCallback onStop;

  const TranscribeProgress({
    super.key,
    required this.progress,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox.square(dimension: 90, child: ListeningWave()),
        Text(
          '${(progress * 100).clamp(0, 100).round()}%',
          style: theme.textTheme.titleLarge,
        ),
        TextButton(onPressed: onStop, child: const Text('Stop')),
      ],
    );
  }
}
