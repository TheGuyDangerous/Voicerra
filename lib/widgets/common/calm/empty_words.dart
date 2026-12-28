import 'package:material_ui/material_ui.dart';

class EmptyWords extends StatelessWidget {
  final String title;
  final String text;

  const EmptyWords({super.key, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            style: theme.textTheme.displayLarge?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(text, style: theme.textTheme.titleLarge),
        const SizedBox(height: 32),
      ],
    );
  }
}
