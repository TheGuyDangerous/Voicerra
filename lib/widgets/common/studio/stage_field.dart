import 'package:material_ui/material_ui.dart';

class StageField extends StatelessWidget {
  final TextEditingController controller;

  const StageField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: TextField(
        controller: controller,
        minLines: 4,
        maxLines: 8,
        cursorColor: color,
        textCapitalization: TextCapitalization.sentences,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontSize: 18,
          height: 1.5,
          color: color,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'Write or paste any text',
          hintStyle: TextStyle(color: color.withValues(alpha: 0.7)),
        ),
      ),
    );
  }
}
