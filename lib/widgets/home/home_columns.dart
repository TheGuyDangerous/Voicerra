import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/split/aside_page.dart';
import 'package:voicerra/widgets/common/split/entry_hint.dart';
import 'package:voicerra/widgets/home/calm/calm_home.dart';
import 'package:voicerra/widgets/home/calm/latest_texts.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/studio/last_done.dart';
import 'package:voicerra/widgets/home/studio/studio_home.dart';

class HomeColumns extends StatelessWidget {
  final ListeningController controller;
  final LiveTranslation translation;
  final List<SavedText> texts;
  final FileTranscriber? job;
  final ScrollController scroll;
  final HomeActions actions;

  const HomeColumns({
    super.key,
    required this.controller,
    required this.translation,
    required this.texts,
    required this.job,
    required this.scroll,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final language = SpeechSettings.instance.value;

    return AsidePage(
      page: ByLook(
        calm: CalmHome(
          controller: controller,
          language: language,
          translation: translation,
          texts: texts,
          job: job,
          scroll: scroll,
          actions: actions,
        ),
        studio: StudioHome(
          controller: controller,
          language: language,
          translation: translation,
          texts: texts,
          job: job,
          scroll: scroll,
          actions: actions,
        ),
      ),
      hint: texts.isEmpty && job == null
          ? const EntryHint(
              icon: Iconsax.document_text_copy,
              text: 'Your texts are kept here.',
            )
          : null,
      aside: ByLook(
        calm: LatestTexts(texts: texts, job: job, actions: actions),
        studio: LastDone(texts: texts, job: job, actions: actions),
      ),
    );
  }
}
