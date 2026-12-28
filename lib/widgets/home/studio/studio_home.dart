import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/home/listen_button.dart';
import 'package:voicerra/widgets/home/studio/home_desk.dart';
import 'package:voicerra/widgets/home/studio/listening_stage.dart';
import 'package:voicerra/widgets/home/studio/live_text.dart';
import 'package:voicerra/widgets/home/studio/ready_stage.dart';
import 'package:voicerra/widgets/home/words_header.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class StudioHome extends StatelessWidget {
  final ListeningController controller;
  final ScrollController scroll;
  final SpokenLanguage language;
  final VoidCallback onLanguage;
  final VoidCallback onListen;
  final VoidCallback onClear;
  final VoidCallback onOpenFile;
  final VoidCallback onTranslate;

  const StudioHome({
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
      children: [
        if (isLive) ...[
          ListeningStage(controller: controller, onTap: onListen),
          LineCard(
            leading: LanguageDisc(language: language),
            title: language.name,
            subtitle: 'You speak',
            onTap: onLanguage,
          ),
        ] else ...[
          ReadyStage(language: language, onTap: onListen),
          HomeDesk(
            language: language,
            onLanguage: onLanguage,
            onOpenFile: onOpenFile,
            onTranslate: onTranslate,
          ),
        ],
        if (!isLive && !transcript.isEmpty)
          WordsHeader(text: transcript.text, onClear: onClear),
        for (final text in transcript.finished) LiveText(settled: text),
        if (isLive) LiveText(fresh: transcript.running),
      ],
    );
  }
}
