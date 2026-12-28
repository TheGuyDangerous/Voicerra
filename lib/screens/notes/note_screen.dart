import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/notes/note_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/full_page_entry.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<void> openNote(
  BuildContext context, {
  Note? note,
  NotesLibrary? library,
  bool startsListening = false,
}) {
  final page = NoteScreen(
    key: GlobalKey(),
    note: note,
    startsListening: startsListening,
    library: library,
  );
  Future<void> openBeside() =>
      openEntry<void>(context, entry: note?.id ?? page, builder: (_) => page);

  if (WindowLayout.of(context) != WindowLayout.phone) return openBeside();
  return Navigator.of(context, rootNavigator: true).push(
    MaterialPageRoute<void>(
      builder: (_) => FullPageEntry(
        onWider: () {
          if (context.mounted) openBeside();
        },
        child: page,
      ),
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
