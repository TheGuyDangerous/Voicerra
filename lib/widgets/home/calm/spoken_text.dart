import 'package:material_ui/material_ui.dart';

class SpokenText extends StatelessWidget {
  final String text;
  final bool isPast;
  final bool isRunning;

  const SpokenText({
    super.key,
    required this.text,
    this.isPast = false,
    this.isRunning = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isPast ? theme.colorScheme.onSurfaceVariant : null;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SelectableText(
        text,
        style: isRunning
            ? theme.textTheme.headlineMedium
            : theme.textTheme.titleLarge?.copyWith(color: color),
      ),
    );
  }
}
