import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/utils/note_detail.dart';
import 'package:voicerra/widgets/common/keyboard_space.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/read_to_me_row.dart';
import 'package:voicerra/widgets/home/calm/listening_dock.dart';
import 'package:voicerra/widgets/notes/calm/note_dock.dart';
import 'package:voicerra/widgets/notes/note_actions.dart';
import 'package:voicerra/widgets/notes/note_field.dart';

class CalmNote extends StatelessWidget {
  final NoteController controller;
  final ScrollController scroll;
  final NoteActions actions;
  final Widget button;
  final bool isNew;

  const CalmNote({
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
    final note = controller.note;
    final isListening = controller.isListening;
    final dock = isListening
        ? ListeningDock(
            controller: controller.listening,
            onTap: actions.onListen,
          )
        : NoteDock(actions: actions, isImportant: note.isImportant);

    return PageFrame(
      title: 'Note',
      button: button,
      scroll: scroll,
      dock: dock,
      children: [
        NoteField(
          controller: controller.fields.title,
          hint: 'Title',
          style: theme.textTheme.displaySmall,
          hintColor: theme.colorScheme.outline,
          isLocked: isListening,
        ),
        Text(calmNoteDetail(note), style: theme.textTheme.bodySmall),
        const SizedBox(height: 12),
        NoteField(
          controller: controller.fields.words,
          hint: 'Write, or tap the microphone and talk',
          style: theme.textTheme.titleLarge,
          hintColor: theme.colorScheme.outline,
          minLines: 6,
          isLocked: isListening,
          isFocused: isNew,
        ),
        if (!isListening) ReadToMeRow(onTap: actions.onRead),
        const KeyboardSpace(),
      ],
    );
  }
}
