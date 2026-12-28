import 'package:material_ui/material_ui.dart';

class CalmWelcome extends StatelessWidget {
  final String title;
  final String text;

  const CalmWelcome({super.key, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: theme.textTheme.displayMedium),
        ),
        const SizedBox(height: 12),
        Text(text, style: theme.textTheme.titleLarge),
        const SizedBox(height: 24),
      ],
    );
  }
}
