import 'package:material_ui/material_ui.dart';

class TranscriptText extends StatelessWidget {
  final String text;

  const TranscriptText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SelectableText(text, style: theme.textTheme.titleLarge),
    );
  }
}
