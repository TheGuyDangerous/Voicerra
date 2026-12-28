import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/screens/translation/choose_translation.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';
import 'package:voicerra/widgets/texts/calm/text_languages.dart';
import 'package:voicerra/widgets/texts/studio/spoken_card.dart';
import 'package:voicerra/widgets/texts/studio/text_switch.dart';
import 'package:voicerra/widgets/texts/translation_progress.dart';

class ReadingChoice extends StatelessWidget {
  final RecordingController controller;
  final SavedText text;
  final RecordingActions actions;

  const ReadingChoice({
    super.key,
    required this.controller,
    required this.text,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final recording = controller.recording;
    final translation = controller.translation;
    final language = translation?.language;
    final isShown = translation?.isShown ?? false;
    final when = formatSpokenAt(recording.recordedAt, DateTime.now());
    final onChange = canTranslate(translation)
        ? actions.onReadingLanguage
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        ByLook(
          calm: TextLanguages(
            text: text,
            translation: translation,
            onChange: onChange,
          ),
          studio: Column(
            spacing: 12,
            children: [
              SpokenCard(
                text: text,
                reading: isShown ? language : null,
                onReadingLanguage: onChange,
                note: '$when, ${formatLength(recording.length)}',
              ),
              if (language != null)
                TextSwitch(text: text, translation: translation!),
            ],
          ),
        ),
        if (controller.step != RecordingStep.written)
          Text(
            recordingTextLabel(controller.texts, recording),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        if (translation != null && translation.needsWork)
          TranslationProgress(
            translation: translation,
            onGoOn: actions.onTranslate,
          ),
      ],
    );
  }
}
