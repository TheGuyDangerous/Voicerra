import 'package:flutter/foundation.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/services/notes_library.dart';

class NoteSaver {
  static const String failed = 'The note could not be saved.';

  final NotesLibrary library;
  final ValueChanged<String> onFailed;
  Note _saved;
  Future<void> _last = Future.value();

  NoteSaver(this.library, this._saved, {required this.onFailed});

  bool get isEmpty => _saved.isEmpty;

  bool has(Note note) => mapEquals(note.toJson(), _saved.toJson());

  Future<void> save(Note note) => _last = _last.then((_) => _write(note));

  Future<void> _write(Note note) async {
    if (has(note)) return;
    try {
      await library.save(note);
      _saved = note;
    } catch (_) {
      onFailed(failed);
    }
  }
}
