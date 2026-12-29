import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/widgets/common/nothing_found.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/notes/studio/note_grid.dart';
import 'package:voicerra/widgets/notes/studio/note_stage.dart';

class StudioNotes extends StatelessWidget {
  final Widget button;
  final List<Note> notes;
  final ValueChanged<String> onSearch;
  final ValueChanged<Note> onOpen;

  const StudioNotes({
    super.key,
    required this.button,
    required this.notes,
    required this.onSearch,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final first = notes.firstOrNull;

    return PageFrame(
      title: 'Notes',
      button: button,
      sliver: NoteGrid(notes: notes.skip(1).toList(), onOpen: onOpen),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            if (first != null)
              ChosenRow(
                entry: first.id,
                child: NoteStage(note: first, onTap: () => onOpen(first)),
              ),
            SearchField(
              key: const ValueKey('search'),
              hint: 'Search notes',
              onChanged: onSearch,
            ),
          ],
        ),
        if (first == null) const NothingFound(text: 'No note has these words.'),
      ],
    );
  }
}
