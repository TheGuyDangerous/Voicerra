import 'package:flutter/foundation.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/services/notes_database.dart';

class NotesLibrary with ChangeNotifier {
  static final NotesLibrary instance = NotesLibrary(NotesDatabase());

  final NotesDatabase _database;
  List<Note>? notes;

  NotesLibrary(this._database);

  Future<void> load() async => _show(await _database.readNotes());

  Future<void> save(Note note) async {
    await _database.save(note);
    _show([note, ..._without(note)]);
  }

  Future<void> delete(Note note) async {
    await _database.delete(note.id);
    _show(_without(note));
  }

  List<Note> _without(Note note) =>
      (notes ?? []).where((other) => other.id != note.id).toList();

  void _show(List<Note> next) {
    notes = next..sort(_compare);
    notifyListeners();
  }

  static int _compare(Note a, Note b) {
    if (a.isImportant != b.isImportant) return a.isImportant ? -1 : 1;
    return b.createdTime.compareTo(a.createdTime);
  }
}
