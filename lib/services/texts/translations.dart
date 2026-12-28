import 'package:voicerra/services/texts/texts_database.dart';

class Translations {
  static const String _current = '''
FROM translations t JOIN pieces p
ON p.text = t.text AND p.number = t.number AND p.words = t.original
''';

  final TextsDatabase _texts;

  const Translations(this._texts);

  Future<List<String>> languagesOf(int text) async {
    final db = await _texts.connection;
    final rows = await db.rawQuery(
      'SELECT DISTINCT t.language AS language $_current WHERE t.text = ?',
      [text],
    );
    return [for (final row in rows) row['language'] as String];
  }

  Future<Map<int, String>> read(int text, String language) async {
    final db = await _texts.connection;
    final rows = await db.rawQuery(
      'SELECT t.number AS number, t.words AS words $_current '
      'WHERE t.text = ? AND t.language = ?',
      [text, language],
    );
    return {
      for (final row in rows) row['number'] as int: row['words'] as String,
    };
  }

  Future<List<Map<String, Object?>>> rowsOf(int text) async {
    final db = await _texts.connection;
    return db.query('translations', where: 'text = ?', whereArgs: [text]);
  }

  Future<void> putBack(List<Map<String, Object?>> rows) async {
    final batch = (await _texts.connection).batch();
    for (final row in rows) {
      batch.insert('translations', row);
    }
    await batch.commit(noResult: true);
  }

  Future<void> save(
    int text,
    String language,
    int number, {
    required String original,
    required String words,
  }) async {
    final db = await _texts.connection;
    await db.execute(
      'INSERT OR REPLACE INTO translations SELECT ?, ?, ?, ?, ? '
      'WHERE EXISTS (SELECT 1 FROM texts WHERE id = ?)',
      [text, language, number, original, words, text],
    );
  }
}
