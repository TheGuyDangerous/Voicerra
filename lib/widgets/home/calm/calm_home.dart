import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/home/calm/home_sentence.dart';
import 'package:voicerra/widgets/home/calm/listening_dock.dart';
import 'package:voicerra/widgets/home/calm/live_sentence.dart';
import 'package:voicerra/widgets/home/calm/spoken_text.dart';
import 'package:voicerra/widgets/home/listen_button.dart';
import 'package:voicerra/widgets/home/words_header.dart';

class CalmHome extends StatelessWidget {
  final ListeningController controller;
  final ScrollController scroll;
  final SpokenLanguage language;
  final VoidCallback onLanguage;
  final VoidCallback onListen;
  final VoidCallback onClear;
  final VoidCallback onOpenFile;
  final VoidCallback onTranslate;

  const CalmHome({
    super.key,
    required this.controller,
    required this.scroll,
    required this.language,
    required this.onLanguage,
    required this.onListen,
    required this.onClear,
    required this.onOpenFile,
    required this.onTranslate,
  });

  @override
  Widget build(BuildContext context) {
    final transcript = controller.transcript;
    final isLive = controller.step != ListeningStep.off;

    return PageFrame(
      title: 'Voicerra',
      button: ListenButton(isListening: controller.isOn, onTap: onListen),
      scroll: scroll,
      dock: ListeningDock(controller: controller, onTap: onListen),
      children: [
        if (isLive)
          LiveSentence(
            language: language,
            hasText: !transcript.isEmpty,
            onLanguage: onLanguage,
          )
        else
          HomeSentence(
            language: language,
            onLanguage: onLanguage,
            onOpenFile: onOpenFile,
            onTranslate: onTranslate,
          ),
        if (!isLive && !transcript.isEmpty)
          WordsHeader(text: transcript.text, onClear: onClear),
        for (final text in transcript.finished)
          SpokenText(text: text, isPast: isLive),
        if (transcript.running.isNotEmpty)
          SpokenText(text: transcript.running, isRunning: true),
      ],
    );
  }
}
