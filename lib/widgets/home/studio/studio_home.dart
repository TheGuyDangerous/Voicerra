import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/home/listen_button.dart';
import 'package:voicerra/widgets/home/studio/listen_stage.dart';
import 'package:voicerra/widgets/home/studio/text_card.dart';

class StudioHome extends StatelessWidget {
  final HomeController controller;
  final VoidCallback onListen;
  final VoidCallback onOpenFile;
  final VoidCallback onTranslate;

  const StudioHome({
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
      children: [
        ListenStage(
          isListening: isListening,
          levels: controller.levels,
          onTap: onListen,
        ),
        if (text.isNotEmpty) TextCard(label: 'You said', text: text),
        TwinRow(
          left: DeskCard(
            leading: const IconDisc(icon: Iconsax.folder_open_copy),
            title: 'Open file',
            subtitle: 'Audio to text',
            onTap: onOpenFile,
          ),
          right: DeskCard(
            leading: const IconDisc(icon: Iconsax.translate_copy),
            title: 'Translate',
            subtitle: 'Into English',
            onTap: onTranslate,
          ),
        ),
      ],
    );
  }
}
