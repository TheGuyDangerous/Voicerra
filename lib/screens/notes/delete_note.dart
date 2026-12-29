import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_controller.dart';
import 'package:voicerra/utils/messages.dart';

Future<void> deleteNote(BuildContext context, NoteController controller) {
  return attempt(context, () async {
    await controller.delete();
    if (!context.mounted) return;
    final (library, note) = (controller.library, controller.note);
    if (!note.isEmpty) {
      showDeleted(
        context,
        'The note is deleted.',
        onUndo: () => library.save(note).ignore(),
      );
    }
    Navigator.pop(context);
  }, onError: 'The note could not be deleted.');
}
