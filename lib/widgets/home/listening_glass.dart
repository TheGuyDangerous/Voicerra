import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

class ListeningGlass extends StatelessWidget {
  static const Map<ListeningStep, String> _labels = {
    ListeningStep.off: 'Tap the mic and talk',
    ListeningStep.paused: 'Paused by the phone',
    ListeningStep.finishing: 'Writing the last words',
  };

  final ListeningStep step;
  final String lastWords;

  const ListeningGlass({
    super.key,
    required this.step,
    required this.lastWords,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = _labels[step];

    return Container(
      height: 150,
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(30),
      ),
      child: label != null
          ? Text(label, style: theme.textTheme.titleLarge)
          : Column(
              children: [
                const Expanded(child: ListeningWave()),
                if (lastWords.isNotEmpty)
                  Text(
                    lastWords,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.fade,
                    style: theme.textTheme.titleMedium,
                  ),
              ],
            ),
    );
  }
}
