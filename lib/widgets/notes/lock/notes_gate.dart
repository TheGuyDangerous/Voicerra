import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/widgets/notes/lock/locked_notes.dart';

class NotesGate extends StatelessWidget {
  final Widget child;
  final bool isActive;
  final Widget locked;

  const NotesGate({
    super.key,
    required this.child,
    this.isActive = true,
    this.locked = const LockedNotes(),
  });

  @override
  Widget build(BuildContext context) {
    final lock = NotesLock.instance;

    return ListenableBuilder(
      listenable: lock,
      builder: (context, _) {
        final isLocked = isActive && lock.isLocked;
        final isHidden = isActive && lock.isHidden;

        return Stack(
          fit: StackFit.expand,
          children: [
            Offstage(
              offstage: isHidden,
              child: HeroMode(
                enabled: !isHidden,
                child: ExcludeFocus(excluding: isLocked, child: child),
              ),
            ),
            if (isLocked) locked else if (isHidden) const Scaffold(),
          ],
        );
      },
    );
  }
}
