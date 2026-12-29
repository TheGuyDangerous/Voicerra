import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/recorder/empty/empty_picture.dart';

class StudioEmptyRecorder extends StatelessWidget {
  final Animation<double> motion;
  final String title;
  final String text;

  const StudioEmptyRecorder({
    super.key,
    required this.motion,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: EmptyPicture(
              motion: motion,
              color: color,
              cardColor: color.withValues(alpha: 0.14),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: theme.textTheme.headlineLarge?.copyWith(
              color: color,
              height: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(text, style: theme.textTheme.bodyLarge?.copyWith(color: color)),
        ],
      ),
    );
  }
}
