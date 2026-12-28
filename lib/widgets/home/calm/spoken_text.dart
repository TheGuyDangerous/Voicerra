import 'package:material_ui/material_ui.dart';

class SpokenText extends StatelessWidget {
  final String text;
  final bool isPast;

  const SpokenText({super.key, required this.text, this.isPast = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(top: isPast ? 12 : 20),
      child: SelectableText(
        text,
        style: isPast
            ? theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              )
            : theme.textTheme.headlineMedium,
      ),
    );
  }
}
