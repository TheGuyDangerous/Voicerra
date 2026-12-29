import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/widgets/common/keyboard_space.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/read_to_me_row.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/home/studio/listening_stage.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';
import 'package:voicerra/widgets/notes/note_field.dart';
import 'package:voicerra/widgets/notes/studio/note_desk.dart';
import 'package:voicerra/widgets/notes/studio/title_stage.dart';

class StudioNote extends StatelessWidget {
  final NoteController controller;
  final ScrollController scroll;
  final NoteActions actions;
  final Widget button;
  final bool isNew;

  const StudioNote({
    super.key,
    required this.controller,
    required this.scroll,
    required this.actions,
    required this.button,
    required this.isNew,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isListening = controller.isListening;

    return PageFrame(
      title: 'Note',
      button: button,
      scroll: scroll,
      children: [
        isListening
            ? ListeningStage(
                controller: controller.listening,
                onTap: actions.onListen,
              )
            : TitleStage(controller: controller),
        StudioCard(
          child: NoteField(
            controller: controller.fields.words,
            hint: 'Write, or tap the microphone and talk',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              height: 1.45,
            ),
            hintColor: theme.colorScheme.onSurfaceVariant,
            minLines: 6,
            isLocked: isListening,
            isFocused: isNew,
          ),
        ),
        if (!isListening) ReadToMeRow(onTap: actions.onRead),
        if (!isListening)
          NoteDesk(actions: actions, isImportant: controller.note.isImportant),
        const KeyboardSpace(),
      ],
    );
  }
}
