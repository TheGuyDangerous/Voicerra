import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/widgets/notes/note_card.dart';

class NoteGrid extends StatelessWidget {
  final List<Note> notes;
  final ValueChanged<Note> onSelected;

  const NoteGrid({super.key, required this.notes, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return MasonryGridView.count(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 24),
      itemCount: notes.length,
      crossAxisCount: 2,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteCard(
          note: note,
          index: index,
          onTap: () => onSelected(note),
        );
      },
    );
  }
}
