import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/widgets/voice/calm/letter_detail.dart';

class LetterInput extends StatelessWidget {
  final VoiceController controller;
  final VoidCallback onLanguage;

  const LetterInput({
    super.key,
    required this.controller,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller.text,
          minLines: 5,
          maxLines: null,
          scrollPadding: EdgeInsets.fromLTRB(20, 20, 20, 40 + keyboardHeight),
          textCapitalization: TextCapitalization.sentences,
          style: theme.textTheme.titleLarge,
          decoration: InputDecoration(
            hintText: 'Write or paste any text',
            hintStyle: theme.textTheme.titleLarge?.copyWith(
              color: colors.outline,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: colors.outlineVariant),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: colors.primary),
            ),
          ),
        ),
        LetterDetail(controller: controller, onLanguage: onLanguage),
      ],
    );
  }
}
