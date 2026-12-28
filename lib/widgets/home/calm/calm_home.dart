import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_controller.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/calm/sound_line.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/home/calm/spoken_text.dart';
import 'package:voicerra/widgets/home/listen_button.dart';

class CalmHome extends StatelessWidget {
  final HomeController controller;
  final VoidCallback onListen;
  final VoidCallback onOpenFile;
  final VoidCallback onTranslate;

  const CalmHome({
    super.key,
    required this.controller,
    required this.onListen,
    required this.onOpenFile,
    required this.onTranslate,
  });

  @override
  Widget build(BuildContext context) {
    final isListening = controller.isListening;
    final text = controller.text;

    return PageFrame(
      title: 'Voicerra',
      button: ListenButton(isListening: isListening, onTap: onListen),
      dock: SoundLine(
        icon: isListening ? Iconsax.pause_copy : Iconsax.microphone_copy,
        tooltip: isListening ? 'Stop' : 'Listen',
        label: isListening ? 'Tap to stop' : 'Tap to listen',
        levels: controller.levels,
        progress: isListening ? 1 : 0,
        onTap: onListen,
      ),
      children: [
        if (text.isEmpty) ...[
          const SentenceLine(text: 'Say it out loud'),
          SentenceLine(
            text: isListening ? 'Listening' : 'Read it here',
            icon: Iconsax.microphone_copy,
            onTap: onListen,
          ),
        ] else
          SpokenText(text: text),
        const SizedBox(height: 16),
        ItemRow(
          icon: Iconsax.document_upload_copy,
          title: 'Open an audio file',
          subtitle: 'Its words become text',
          onTap: onOpenFile,
        ),
        ItemRow(
          icon: Iconsax.translate_copy,
          title: 'Translate a text',
          subtitle: 'Type it and read it in English',
          onTap: onTranslate,
        ),
      ],
    );
  }
}
