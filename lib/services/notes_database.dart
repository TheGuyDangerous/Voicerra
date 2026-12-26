import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/models/note.dart';

class NotesDatabase {
  static const String _table = 'notes';
  static final NotesDatabase instance = NotesDatabase._();

  NotesDatabase._();

  late final Future<Database> _database = _open();

  Future<Database> _open() async {
    return openDatabase(
      p.join(await getDatabasesPath(), 'notes.db'),
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) {
    return db.execute('''
CREATE TABLE $_table (
  _id INTEGER PRIMARY KEY AUTOINCREMENT,
  isImportant BOOLEAN NOT NULL,
  number INTEGER NOT NULL,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  time TEXT NOT NULL
)
''');
  }

  Future<void> create(Note note) async {
    final db = await _database;
    await db.insert(_table, note.toJson());
  }

  Future<Note> readNote(int id) async {
    final db = await _database;
    final rows = await db.query(_table, where: '_id = ?', whereArgs: [id]);
    return Note.fromJson(rows.first);
  }

  Future<List<Note>> readAllNotes() async {
    final db = await _database;
    final rows = await db.query(_table, orderBy: 'time ASC');
    return rows.map(Note.fromJson).toList();
  }

  Future<void> update(Note note) async {
    final db = await _database;
    await db.update(
      _table,
      note.toJson(),
      where: '_id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete(_table, where: '_id = ?', whereArgs: [id]);
  }
}
