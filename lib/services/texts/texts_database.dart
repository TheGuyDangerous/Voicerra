import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';

class TextsDatabase {
  late final Future<Database> _database = _open();

  Future<Database> _open() async {
    return openDatabase(
      p.join(await getDatabasesPath(), 'texts.db'),
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
CREATE TABLE texts (
  id INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  opening TEXT NOT NULL,
  language TEXT NOT NULL,
  length INTEGER NOT NULL
)
''');
    await db.execute('''
CREATE TABLE pieces (
  text INTEGER NOT NULL,
  number INTEGER NOT NULL,
  words TEXT NOT NULL,
  started INTEGER NOT NULL,
  ended INTEGER NOT NULL,
  language TEXT NOT NULL,
  PRIMARY KEY (text, number)
)
''');
  }

  Future<List<SavedText>> readTexts() async {
    final db = await _database;
    final rows = await db.query('texts', orderBy: 'id DESC');
    return rows.map(SavedText.fromRow).toList();
  }

  Future<List<SpeechPiece>> readPieces(int id) async {
    final db = await _database;
    final rows = await db.query(
      'pieces',
      where: 'text = ?',
      whereArgs: [id],
      orderBy: 'number',
    );
    return rows.map(SpeechPiece.fromRow).toList();
  }

  Future<void> save(SavedText text, List<SpeechPiece> pieces, int from) async {
    final batch = (await _database).batch();
    batch.insert(
      'texts',
      text.toRow(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    batch.delete(
      'pieces',
      where: 'text = ? AND number >= ?',
      whereArgs: [text.id, from],
    );
    for (int number = from; number < pieces.length; number++) {
      batch.insert('pieces', {
        'text': text.id,
        'number': number,
        ...pieces[number].toRow(),
      });
    }
    await batch.commit(noResult: true);
  }

  Future<void> delete(int id) async {
    final batch = (await _database).batch();
    batch.delete('texts', where: 'id = ?', whereArgs: [id]);
    batch.delete('pieces', where: 'text = ?', whereArgs: [id]);
    await batch.commit(noResult: true);
  }
}
