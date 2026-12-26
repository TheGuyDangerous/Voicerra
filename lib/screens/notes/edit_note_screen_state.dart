import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/edit_note_screen.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/widgets/notes/note_form.dart';

class EditNoteScreenState extends State<EditNoteScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _title = TextEditingController(
    text: widget.note?.title,
  );
  late final TextEditingController _description = TextEditingController(
    text: widget.note?.description,
  );

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final note = widget.note;
    if (note == null) {
      await NotesDatabase.instance.create(
        Note(
          title: _title.text,
          description: _description.text,
          createdTime: DateTime.now(),
        ),
      );
    } else {
      await NotesDatabase.instance.update(
        note.copy(title: _title.text, description: _description.text),
      );
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.shadow,
      appBar: AppBar(
        toolbarHeight: 75,
        backgroundColor: theme.colorScheme.shadow,
        actionsPadding: const EdgeInsets.only(right: 12),
        actions: [
          IconButton.filled(
            onPressed: _save,
            tooltip: 'Save note',
            iconSize: 36,
            style: IconButton.styleFrom(
              backgroundColor: theme.colorScheme.onInverseSurface,
              foregroundColor: theme.colorScheme.onSurface,
            ),
            icon: const Icon(Iconsax.book_saved_copy),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: NoteForm(title: _title, description: _description),
      ),
    );
  }
}
