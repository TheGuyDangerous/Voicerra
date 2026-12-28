import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/edit_note_screen.dart';
import 'package:voicerra/screens/notes/note_detail_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/notes/empty_notes.dart';
import 'package:voicerra/widgets/notes/note_grid.dart';

class NotesScreenState extends State<NotesScreen> {
  List<Note>? _notes;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Visibility.of(context)) _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await NotesDatabase.instance.readAllNotes();
    if (mounted) setState(() => _notes = notes);
  }

  Future<void> _open(Widget page) async {
    await Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute<void>(builder: (_) => page));
    await _loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    final notes = _notes;

    return PageFrame(
      title: 'Notes',
      button: HeaderButton(
        icon: Iconsax.add_copy,
        tooltip: 'New note',
        onTap: () => _open(const EditNoteScreen()),
      ),
      children: [
        if (notes != null && notes.isEmpty) const EmptyNotes(),
        if (notes != null && notes.isNotEmpty)
          NoteGrid(
            notes: notes,
            onSelected: (note) => _open(NoteDetailScreen(note: note)),
          ),
      ],
    );
  }
}
