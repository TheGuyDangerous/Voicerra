import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/edit_note_screen.dart';
import 'package:voicerra/screens/notes/note_detail_screen.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/widgets/notes/note_body.dart';

class NoteDetailScreenState extends State<NoteDetailScreen> {
  late Note _note = widget.note;

  Future<void> _edit() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => EditNoteScreen(note: _note)),
    );
    final note = await NotesDatabase.instance.readNote(_note.id!);
    if (mounted) setState(() => _note = note);
  }

  Future<void> _delete() async {
    await NotesDatabase.instance.delete(_note.id!);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.shadow,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.shadow,
        actionsPadding: const EdgeInsets.only(right: 15),
        actions: [
          IconButton(
            onPressed: _edit,
            tooltip: 'Edit note',
            icon: const Icon(Iconsax.edit_copy),
          ),
          IconButton(
            onPressed: _delete,
            tooltip: 'Delete note',
            icon: const Icon(Iconsax.trash_copy),
          ),
        ],
      ),
      body: NoteBody(note: _note),
    );
  }
}
