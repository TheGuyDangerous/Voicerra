import 'package:material_ui/material_ui.dart';

class LetterField extends StatelessWidget {
  final TextEditingController controller;

  const LetterField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return TextField(
      controller: controller,
      minLines: 5,
      maxLines: null,
      scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 40 + keyboardHeight),
      textCapitalization: TextCapitalization.sentences,
      style: theme.textTheme.titleLarge,
      decoration: InputDecoration(
        hintText: 'Write or paste any text',
        hintStyle: theme.textTheme.titleLarge?.copyWith(color: colors.outline),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: colors.primary),
        ),
      ),
    );
  }
}
