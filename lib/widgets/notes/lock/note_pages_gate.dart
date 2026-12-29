import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_pages.dart';
import 'package:voicerra/widgets/notes/lock/locked_notes.dart';
import 'package:voicerra/widgets/notes/lock/notes_gate.dart';

class NotePagesGate extends StatelessWidget {
  final Widget child;

  const NotePagesGate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final pages = NotePages.instance;

    return ListenableBuilder(
      listenable: pages,
      builder: (context, child) => NotesGate(
        isActive: pages.isOpen,
        locked: Overlay.wrap(child: LockedNotes(onBack: pages.close)),
        child: child!,
      ),
      child: child,
    );
  }
}
