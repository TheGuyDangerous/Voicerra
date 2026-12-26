import 'package:material_ui/material_ui.dart';

class TranslateInput extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const TranslateInput({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('English ( US )', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          onChanged: onChanged,
          minLines: 5,
          maxLines: 5,
          style: theme.textTheme.displayLarge,
          decoration: InputDecoration(
            hintText: 'Enter text',
            hintStyle: theme.textTheme.displayLarge?.copyWith(
              color: theme.colorScheme.inversePrimary,
            ),
            border: InputBorder.none,
          ),
        ),
      ],
    );
  }
}
