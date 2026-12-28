import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/common/wave.dart';

class ListenStage extends StatelessWidget {
  final bool isListening;
  final List<double> levels;
  final VoidCallback onTap;

  const ListenStage({
    super.key,
    required this.isListening,
    required this.levels,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StageCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          StageText(
            title: isListening ? 'Listening' : 'Tap and talk',
            subtitle: isListening
                ? 'Tap to stop'
                : 'Your words appear here as text.',
          ),
          Wave(
            levels: levels,
            height: isListening ? 88 : 48,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ],
      ),
    );
  }
}
