import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

class AccuracyGlass extends StatelessWidget {
  final bool isListening;
  final double confidence;

  const AccuracyGlass({
    super.key,
    required this.isListening,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 150,
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(30),
      ),
      child: isListening
          ? const ListeningWave()
          : Text(
              'Accuracy: ${(confidence * 100).toStringAsFixed(1)}%',
              style: theme.textTheme.headlineMedium,
            ),
    );
  }
}
