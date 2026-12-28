import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';

class StudioWelcome extends StatelessWidget {
  final String title;
  final String text;

  const StudioWelcome({super.key, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: color,
                height: 1,
              ),
            ),
          ),
          Text(text, style: theme.textTheme.bodyLarge?.copyWith(color: color)),
        ],
      ),
    );
  }
}
