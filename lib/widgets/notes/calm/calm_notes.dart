import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/widgets/common/nothing_found.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/notes/calm/note_row.dart';

class CalmNotes extends StatelessWidget {
  final Widget button;
  final List<Note> notes;
  final ValueChanged<String> onSearch;
  final ValueChanged<Note> onOpen;

  const CalmNotes({
    super.key,
    required this.button,
    required this.notes,
    required this.onSearch,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Notes',
      button: button,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SearchField(hint: 'Search in your notes', onChanged: onSearch),
        ),
        if (notes.isEmpty) const NothingFound(text: 'No note has these words.'),
        for (final note in notes)
          ChosenRow(
            entry: note.id,
            child: NoteRow(note: note, onTap: () => onOpen(note)),
          ),
      ],
    );
  }
}
