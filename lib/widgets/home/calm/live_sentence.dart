import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/heard_language.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';

class LiveSentence extends StatelessWidget {
  final SpokenLanguage language;
  final Transcript transcript;
  final VoidCallback onLanguage;

  const LiveSentence({
    super.key,
    required this.language,
    required this.transcript,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heard = HeardLanguage(chosen: language, found: transcript.language);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SentenceLine(
          text: heard.language.name,
          style: theme.textTheme.displaySmall,
          onTap: onLanguage,
        ),
        Text(heard.source, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 16),
        if (transcript.isEmpty) ...[
          const SentenceLine(text: 'Listening'),
          const SizedBox(height: 8),
          Text(HeardLanguage.hint, style: theme.textTheme.bodyMedium),
        ],
      ],
    );
  }
}
