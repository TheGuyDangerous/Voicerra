import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_text.dart';
import 'package:voicerra/widgets/common/calm/letter_field.dart';
import 'package:voicerra/widgets/voice/calm/letter_detail.dart';

class LetterInput extends StatelessWidget {
  final VoiceText text;
  final VoidCallback onLanguage;

  const LetterInput({super.key, required this.text, required this.onLanguage});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LetterField(controller: text.field),
        LetterDetail(text: text, onLanguage: onLanguage),
      ],
    );
  }
}
