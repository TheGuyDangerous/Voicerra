import 'package:voicerra/models/note.dart';
import 'package:voicerra/services/notes_database.dart';

class FakeNotes extends NotesDatabase {
  final Map<int, Note> saved = {};

  FakeNotes([List<Note> notes = const []]) {
    for (final note in notes) {
      saved[note.id] = note;
    }
  }

  @override
  Future<List<Note>> readNotes() async => saved.values.toList();

  @override
  Future<void> save(Note note) async => saved[note.id] = note;

  @override
  Future<void> delete(int id) async => saved.remove(id);
}
