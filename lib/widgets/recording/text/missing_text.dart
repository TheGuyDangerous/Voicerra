import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class MissingText extends StatelessWidget {
  final RecordingController controller;

  const MissingText({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recording = controller.recording;
    final label = recordingTextLabel(controller.texts, recording);

    return ByLook(
      calm: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text(
          label,
          style: theme.textTheme.displaySmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
      ),
      studio: LineCard(
        leading: LanguageDisc(language: anyLanguage),
        title: label,
        subtitle: formatSpokenAt(recording.recordedAt, DateTime.now()),
      ),
    );
  }
}
