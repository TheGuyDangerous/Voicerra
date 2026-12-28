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
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: notes.length,
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteCard(note: note, onTap: () => onSelected(note));
      },
    );
  }
}
