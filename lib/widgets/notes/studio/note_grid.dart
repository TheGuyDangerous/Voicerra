import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/notes/studio/note_card.dart';

class NoteGrid extends StatelessWidget {
  final List<Note> notes;
  final ValueChanged<Note> onOpen;

  const NoteGrid({super.key, required this.notes, required this.onOpen});

  int _columnsIn(BuildContext context) {
    final hasRoom = MediaQuery.sizeOf(context).width >= 720;
    final layout = WindowLayout.of(context);
    return layout.choose(phone: 2, medium: hasRoom ? 3 : 2, wide: 1);
  }

  @override
  Widget build(BuildContext context) {
    return MasonryGridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: notes.length,
      crossAxisCount: _columnsIn(context),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      itemBuilder: (context, index) {
        final note = notes[index];
        return ChosenRow(
          entry: note.id,
          child: NoteCard(note: note, onTap: () => onOpen(note)),
        );
      },
    );
  }
}
