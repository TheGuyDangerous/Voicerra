import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/notes/note_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/notes_library.dart';

Future<void> openNote(
  BuildContext context, {
  Note? note,
  bool startsListening = false,
}) {
  return Navigator.of(context, rootNavigator: true).push(
    MaterialPageRoute<void>(
      builder: (_) => NoteScreen(note: note, startsListening: startsListening),
    ),
  );
}

class NoteScreen extends StatefulWidget {
  final Note? note;
  final bool startsListening;
  final NotesLibrary? library;
  final ListeningController? listening;
  final ModelDownloads? downloads;

  const NoteScreen({
    super.key,
    this.note,
    this.startsListening = false,
    this.library,
    this.listening,
    this.downloads,
  });

  @override
  State<NoteScreen> createState() => NoteScreenState();
}
