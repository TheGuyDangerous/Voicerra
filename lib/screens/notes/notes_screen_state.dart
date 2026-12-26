import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/edit_note_screen.dart';
import 'package:voicerra/screens/notes/note_detail_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/notes/empty_notes.dart';
import 'package:voicerra/widgets/notes/note_grid.dart';

class NotesScreenState extends State<NotesScreen> {
  List<Note>? _notes;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await NotesDatabase.instance.readAllNotes();
    if (mounted) setState(() => _notes = notes);
  }

  Future<void> _open(Widget page) async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => page));
    await _loadNotes();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notes = _notes;

    return Scaffold(
      backgroundColor: theme.colorScheme.onSecondary,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            PageHeader(
              title: 'Notes',
              trailing: HeaderButton(
                icon: Iconsax.add_copy,
                tooltip: 'New note',
                onTap: () => _open(const EditNoteScreen()),
              ),
            ),
            if (notes != null)
              Expanded(
                child: notes.isEmpty
                    ? const EmptyNotes()
                    : NoteGrid(
                        notes: notes,
                        onSelected: (note) =>
                            _open(NoteDetailScreen(note: note)),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}
