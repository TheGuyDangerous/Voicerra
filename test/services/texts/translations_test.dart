import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/texts/texts_tables.dart';

import '../../helpers/real_texts.dart';

void main() {
  late String folder;
  late TextLibrary library;

  setUp(() async {
    folder = await useRealDatabases();
    library = TextLibrary(TextsDatabase());
  });

  Future<void> translate(int number, String original, String words) => library
      .translations
      .save(1, 'hi', number, original: original, words: words);

  test('texts of the version before survive and can be translated', () async {
    final old = await openDatabase(
      p.join(folder, 'texts.db'),
      version: 1,
      onCreate: (db, _) => createTexts(db),
    );
    await old.execute("INSERT INTO texts VALUES (1, '', 'One.', 'en-US', 9)");
    await old.execute("INSERT INTO pieces VALUES (1, 0, 'One.', 2, 5, 'en')");
    await old.close();

    await library.load();
    final piece = (await library.piecesOf(library.texts.single)).single;
    expect(piece.text, 'One.');
    expect(piece.end, const Duration(milliseconds: 5));
    await translate(0, 'One.', 'एक।');
    expect(await library.translations.read(1, 'hi'), {0: 'एक।'});
  });

  test('a translation belongs to the words it was made from', () async {
    await saveText(library, ['One.', 'Two.']);
    await translate(0, 'One.', 'एक।');
    await translate(1, 'Two.', 'दो।');
    await saveText(library, ['One.', 'Three.']);

    expect(await library.translations.read(1, 'hi'), {0: 'एक।'});
    expect(await library.translations.languagesOf(1), ['hi']);
    expect(await library.translations.read(1, 'fr'), isEmpty);
  });

  test('a deleted text takes its translations along', () async {
    final text = await saveText(library, ['One.']);
    await translate(0, 'One.', 'एक।');
    await library.delete(text);
    await translate(0, 'One.', 'एक।');
    await saveText(library, ['One.']);

    expect(await library.translations.read(1, 'hi'), isEmpty);
  });

  test('a deleted text comes back with its translations', () async {
    final text = await saveText(library, ['One.']);
    await translate(0, 'One.', 'एक।');
    final rows = await library.translations.rowsOf(1);
    await library.delete(text);
    await library.save(text, piecesOf(['One.']));
    await library.translations.putBack(rows);

    expect(await library.translations.read(1, 'hi'), {0: 'एक।'});
  });
}
