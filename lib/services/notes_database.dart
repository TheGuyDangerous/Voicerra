import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/models/note.dart';

class NotesDatabase {
  static const String _table = 'notes';

  late final Future<Database> _database = _open();

  Future<Database> _open() async {
    return openDatabase(
      p.join(await getDatabasesPath(), 'notes.db'),
      version: 2,
      onCreate: _createTable,
      onUpgrade: _upgrade,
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
  time TEXT NOT NULL,
  source TEXT NOT NULL DEFAULT ''
)
''');
  }

  Future<void> _upgrade(Database db, int oldVersion, int newVersion) async {
    await db.execute(
      "ALTER TABLE $_table ADD COLUMN source TEXT NOT NULL DEFAULT ''",
    );
    await db.update(_table, {'isImportant': 0});
  }

  Future<List<Note>> readNotes() async {
    final db = await _database;
    final rows = await db.query(_table);
    return rows.map(Note.fromJson).toList();
  }

  Future<void> save(Note note) async {
    final db = await _database;
    await db.insert(
      _table,
      note.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete(_table, where: '_id = ?', whereArgs: [id]);
  }
}
