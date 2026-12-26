import 'package:material_ui/material_ui.dart';

class CloudKeyNote extends StatelessWidget {
  final String text;

  const CloudKeyNote(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(text, style: theme.textTheme.bodyMedium),
    );
  }
}
