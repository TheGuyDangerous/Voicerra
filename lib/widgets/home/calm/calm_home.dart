import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/home/calm/home_sentence.dart';
import 'package:voicerra/widgets/home/calm/latest_texts.dart';
import 'package:voicerra/widgets/home/calm/listening_dock.dart';
import 'package:voicerra/widgets/home/calm/live_sentence.dart';
import 'package:voicerra/widgets/home/calm/spoken_text.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/listen_button.dart';

class CalmHome extends StatelessWidget {
  final ListeningController controller;
  final SpokenLanguage language;
  final LiveTranslation translation;
  final List<SavedText> texts;
  final FileTranscriber? job;
  final ScrollController scroll;
  final HomeActions actions;

  const CalmHome({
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
      dock: ListeningDock(controller: controller, onTap: actions.onListen),
      children: [
        if (isLive) ...[
          LiveSentence(
            language: language,
            translation: translation,
            transcript: transcript,
            onLanguage: actions.onLanguage,
          ),
          for (final piece in transcript.pieces)
            SpokenText(text: piece.text, isPast: true),
          if (transcript.running.isNotEmpty)
            SpokenText(text: transcript.running),
        ] else ...[
          HomeSentence(
            language: language,
            translation: translation,
            actions: actions,
          ),
          if (!isWide) LatestTexts(texts: texts, job: job, actions: actions),
        ],
      ],
    );
  }
}
