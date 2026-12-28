import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/services/notes_library.dart';

void main() {
  late Directory folder;

  setUp(() async {
    folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    databaseFactory = databaseFactoryFfiNoIsolate;
    await databaseFactory.setDatabasesPath(folder.path);
  });

  Future<void> writeOldNotes() async {
    final old = await openDatabase(
      '${folder.path}/notes.db',
      version: 1,
      onCreate: (db, _) => db.execute(
        'CREATE TABLE notes (_id INTEGER PRIMARY KEY AUTOINCREMENT, '
        'isImportant BOOLEAN NOT NULL, number INTEGER NOT NULL, '
        'title TEXT NOT NULL, description TEXT NOT NULL, time TEXT NOT NULL)',
      ),
    );
    await old.insert('notes', {
      'isImportant': 1,
      'number': 0,
      'title': 'Old',
      'description': 'Still here',
      'time': '2022-11-12T07:37:59.000',
    });
    await old.close();
  }

  test('notes of the old app stay, and none is starred', () async {
    await writeOldNotes();
    final note = (await NotesDatabase().readNotes()).single;

    expect((note.id, note.title, note.description), (1, 'Old', 'Still here'));
    expect(note.isImportant, isFalse);
    expect(note.source, isNull);
  });

  test('starred notes come first, then the newest', () async {
    final library = NotesLibrary(NotesDatabase());
    for (final id in [1, 2, 3]) {
      await library.save(
        Note(id: id, title: '$id', createdTime: DateTime(2026, 1, id)),
      );
    }
    await library.save(library.notes!.last.copy(isImportant: true));
    await library.load();

    expect([for (final note in library.notes!) note.id], [1, 3, 2]);
    await library.delete(library.notes!.first);
    await library.load();
    expect(library.notes, hasLength(2));
  });
}
