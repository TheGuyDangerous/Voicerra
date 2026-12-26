import 'package:material_ui/material_ui.dart';

class SettingsHeading extends StatelessWidget {
  final String text;

  const SettingsHeading({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 16, 25, 16),
      child: Text(
        text,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
