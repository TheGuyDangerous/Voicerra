import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/texts/texts_tables.dart';

class TextsDatabase {
  late final Future<Database> connection = _open();

  Future<Database> _open() async {
    return openDatabase(
      p.join(await getDatabasesPath(), 'texts.db'),
      version: 2,
      onCreate: (db, _) async {
        await createTexts(db);
        await createTranslations(db);
      },
      onUpgrade: (db, _, _) => createTranslations(db),
    );
  }

  Future<List<SavedText>> readTexts() async {
    final db = await connection;
    final rows = await db.query('texts', orderBy: 'id DESC');
    return rows.map(SavedText.fromRow).toList();
  }

  Future<List<SpeechPiece>> readPieces(int id) async {
    final db = await connection;
    final rows = await db.query(
      'pieces',
      where: 'text = ?',
      whereArgs: [id],
      orderBy: 'number',
    );
    return rows.map(SpeechPiece.fromRow).toList();
  }

  Future<void> save(SavedText text, List<SpeechPiece> pieces, int from) async {
    final batch = (await connection).batch();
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
    final batch = (await connection).batch();
    batch.delete('texts', where: 'id = ?', whereArgs: [id]);
    batch.delete('pieces', where: 'text = ?', whereArgs: [id]);
    batch.delete('translations', where: 'text = ?', whereArgs: [id]);
    await batch.commit(noResult: true);
  }
}
