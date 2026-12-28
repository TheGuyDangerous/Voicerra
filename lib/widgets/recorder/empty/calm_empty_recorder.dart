import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/empty/empty_picture.dart';

class CalmEmptyRecorder extends StatelessWidget {
  final Animation<double> motion;
  final String title;
  final String text;

  const CalmEmptyRecorder({
    super.key,
    required this.motion,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: EmptyPicture(
            motion: motion,
            color: theme.colorScheme.primary,
            cardColor: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
        const SizedBox(height: 24),
        Text(title, style: theme.textTheme.displayMedium),
        const SizedBox(height: 8),
        Text(text, style: theme.textTheme.bodyLarge),
      ],
    );
  }
}
