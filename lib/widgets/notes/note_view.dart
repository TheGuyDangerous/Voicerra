import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/home/listen_button.dart';
import 'package:voicerra/widgets/notes/calm/calm_note.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';
import 'package:voicerra/widgets/notes/studio/studio_note.dart';

class NoteView extends StatelessWidget {
  final NoteController controller;
  final ScrollController scroll;
  final NoteActions actions;
  final bool isNew;

  const NoteView({
    super.key,
    required this.controller,
    required this.scroll,
    required this.actions,
    required this.isNew,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final button = ListenButton(
          isListening: controller.isListening,
          onTap: actions.onListen,
        );
        return ByLook(
          calm: CalmNote(
            controller: controller,
            scroll: scroll,
            actions: actions,
            button: button,
            isNew: isNew,
          ),
          studio: StudioNote(
            controller: controller,
            scroll: scroll,
            actions: actions,
            button: button,
            isNew: isNew,
          ),
        );
      },
    );
  }
}
