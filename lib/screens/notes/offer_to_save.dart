import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/note_saver.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/message/message_action.dart';

void offerToSave(OverlayState overlay, NotesLibrary library, Note note) {
  Future<void> tryAgain() async {
    try {
      await library.save(note);
    } catch (_) {
      offerToSave(overlay, library, note);
    }
  }

  if (!overlay.mounted) return;
  showMessageOn(
    overlay,
    NoteSaver.failed,
    action: MessageAction(label: 'Try again', onPressed: tryAgain),
  );
}
