import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';

class LiveSentence extends StatelessWidget {
  final SpokenLanguage language;
  final bool hasText;
  final VoidCallback onLanguage;

  const LiveSentence({
    super.key,
    required this.language,
    required this.hasText,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SentenceLine(
          text: language.name,
          style: theme.textTheme.displaySmall,
          onTap: onLanguage,
        ),
        Text(
          language.code.isEmpty ? 'Found by itself' : 'Chosen by you',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        if (!hasText) const SentenceLine(text: 'Listening'),
      ],
    );
  }
}
