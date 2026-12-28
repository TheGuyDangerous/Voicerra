import 'package:material_ui/material_ui.dart';

class NoteField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextStyle? style;
  final Color hintColor;
  final int minLines;
  final bool isLocked;
  final bool isFocused;

  const NoteField({
    super.key,
    required this.controller,
    required this.hint,
    required this.style,
    required this.hintColor,
    required this.isLocked,
    this.minLines = 1,
    this.isFocused = false,
  });

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return TextField(
      controller: controller,
      autofocus: isFocused,
      readOnly: isLocked,
      minLines: minLines,
      maxLines: null,
      cursorColor: style?.color,
      scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 40 + keyboardHeight),
      textCapitalization: TextCapitalization.sentences,
      style: style,
      decoration: InputDecoration(
        border: InputBorder.none,
        isCollapsed: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
        hintText: hint,
        hintMaxLines: 3,
        hintStyle: style?.copyWith(color: hintColor),
      ),
    );
  }
}
