import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/heard_language.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/transcript.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';

class LiveSentence extends StatelessWidget {
  final SpokenLanguage language;
  final LiveTranslation translation;
  final Transcript transcript;
  final VoidCallback onLanguage;

  const LiveSentence({
    super.key,
    required this.language,
    required this.translation,
    required this.transcript,
    required this.onLanguage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reading = translation.language;
    final heard = HeardLanguage(
      chosen: language,
      found: transcript.language,
      all: transcript.languages,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SentenceLine(
          text: reading == null
              ? heard.language.name
              : '${heard.language.name}, written in ${reading.name}',
          style: theme.textTheme.displaySmall,
          onTap: onLanguage,
        ),
        Text(heard.source, style: theme.textTheme.bodyMedium),
        if (reading != null)
          Text(translation.promise!, style: theme.textTheme.bodyMedium),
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
