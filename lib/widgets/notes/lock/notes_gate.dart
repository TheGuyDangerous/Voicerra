import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/widgets/notes/lock/locked_notes.dart';

class NotesGate extends StatelessWidget {
  final Widget child;

  const NotesGate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final lock = NotesLock.instance;

    return ListenableBuilder(
      listenable: lock,
      builder: (context, _) => Stack(
        fit: StackFit.expand,
        children: [
          Offstage(
            offstage: lock.isHidden,
            child: HeroMode(
              enabled: !lock.isHidden,
              child: ExcludeFocus(excluding: lock.isLocked, child: child),
            ),
          ),
          if (lock.isLocked)
            const LockedNotes()
          else if (lock.isHidden)
            const Scaffold(),
        ],
      ),
    );
  }
}
