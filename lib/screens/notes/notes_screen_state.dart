import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/notes/notes_view.dart';

class NotesScreenState extends State<NotesScreen> {
  late final NotesLibrary _library = widget.library ?? NotesLibrary.instance;
  String _words = '';

  @override
  void initState() {
    super.initState();
    attempt(context, _library.load, onError: 'The notes could not be opened.');
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _library,
      builder: (context, _) => NotesView(
        notes: _library.notes,
        words: _words,
        onSearch: (words) => setState(() => _words = words.trim()),
        onWrite: () => openNote(context, library: _library),
        onSpeak: () =>
            openNote(context, startsListening: true, library: _library),
        onOpen: (note) => openNote(context, note: note, library: _library),
      ),
    );
  }
}
