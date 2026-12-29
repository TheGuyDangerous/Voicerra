import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/listen_button.dart';
import 'package:voicerra/widgets/home/studio/heard_card.dart';
import 'package:voicerra/widgets/home/studio/home_desk.dart';
import 'package:voicerra/widgets/home/studio/last_done.dart';
import 'package:voicerra/widgets/home/studio/listening_stage.dart';
import 'package:voicerra/widgets/home/studio/live_text.dart';
import 'package:voicerra/widgets/home/studio/ready_stage.dart';

class StudioHome extends StatelessWidget {
  final ListeningController controller;
  final SpokenLanguage language;
  final LiveTranslation translation;
  final List<SavedText> texts;
  final FileTranscriber? job;
  final ScrollController scroll;
  final HomeActions actions;

  const StudioHome({
    super.key,
    required this.controller,
    required this.language,
    required this.translation,
    required this.texts,
    required this.job,
    required this.scroll,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final transcript = controller.writer?.transcript;
    final isLive = controller.step != ListeningStep.off && transcript != null;

    return PageFrame(
      title: 'Voicerra',
      button: ListenButton(
        isListening: controller.isOn,
        onTap: actions.onListen,
      ),
      scroll: scroll,
      children: [
        if (isLive) ...[
          ListeningStage(controller: controller, onTap: actions.onListen),
          HeardCard(
            chosen: language,
            transcript: transcript,
            translation: translation,
            actions: actions,
          ),
          for (final piece in transcript.pieces) LiveText(settled: piece.text),
          LiveText(fresh: transcript.running),
        ] else ...[
          ReadyStage(language: language, onTap: actions.onListen),
          HomeDesk(
            language: language,
            translation: translation,
            actions: actions,
          ),
          if (!isWide) LastDone(texts: texts, job: job, actions: actions),
        ],
      ],
    );
  }
}
