import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';
import 'package:voicerra/widgets/texts/studio/spoken_card.dart';

class TextLanguage extends StatelessWidget {
  final RecordingController controller;

  const TextLanguage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final recording = controller.recording;
    final language = languageOf(controller.text?.language ?? '');
    final isFound = language.code.isNotEmpty;
    final name = isFound
        ? language.name
        : recordingTextLabel(controller.texts, recording);

    return ByLook(
      calm: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text(
          name,
          style: theme.textTheme.displaySmall?.copyWith(
            color: isFound ? colors.primary : colors.outline,
          ),
        ),
      ),
      studio: isFound
          ? SpokenCard(
              name: name,
              language: language,
              time: recording.recordedAt,
              detail: formatLength(recording.length),
            )
          : LineCard(
              leading: LanguageDisc(language: language),
              title: name,
              subtitle: formatSpokenAt(recording.recordedAt, DateTime.now()),
            ),
    );
  }
}
