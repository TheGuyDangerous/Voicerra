import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/models/recording_details.dart';

class RecordingsDatabase {
  static const String _table = 'recordings';

  late final Future<Database> _database = _open();

  Future<Database> _open() async {
    return openDatabase(
      p.join(await getDatabasesPath(), 'recordings.db'),
      version: 1,
      onCreate: _createTable,
    );
  }

  Future<void> _createTable(Database db, int version) {
    return db.execute('''
CREATE TABLE $_table (
  name TEXT PRIMARY KEY,
  length INTEGER NOT NULL,
  marks TEXT NOT NULL,
  text INTEGER,
  step TEXT NOT NULL,
  tries INTEGER NOT NULL,
  language TEXT NOT NULL
)
''');
  }

  Future<List<RecordingDetails>> read() async {
    final db = await _database;
    final rows = await db.query(_table);
    return rows.map(RecordingDetails.fromRow).toList();
  }

  Future<void> save(RecordingDetails details, {String? oldName}) async {
    final batch = (await _database).batch();
    if (oldName != null) {
      batch.delete(_table, where: 'name = ?', whereArgs: [oldName]);
    }
    batch.insert(
      _table,
      details.toRow(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    await batch.commit(noResult: true);
  }

  Future<void> delete(String name) async {
    final db = await _database;
    await db.delete(_table, where: 'name = ?', whereArgs: [name]);
  }
}
