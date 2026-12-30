import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_search.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/texts/texts_tables.dart';

import '../../helpers/real_texts.dart';

void main() {
  test('a text keeps its place when it is saved again', () async {
    await useRealDatabases();
    final library = TextLibrary(TextsDatabase());
    final text = await saveText(library, ['One.']);
    await library.move(text, TextPlace.pinned);
    await saveText(library, ['One.', 'Two.']);
    await library.load();

    expect(library.shown.single.opening, 'One. Two.');
    expect(library.shown.single.place, TextPlace.pinned);
  });

  test('search finds later words, in the archive too', () async {
    await useRealDatabases();
    final library = TextLibrary(TextsDatabase());
    final text = await saveText(library, ['One.', 'The blue house.']);
    await library.move(text, TextPlace.archived);

    expect(library.shown, isEmpty);
    expect(await TextSearch(library).find('BLUE '), hasLength(1));
    expect(await TextSearch(library).find('green'), isEmpty);
  });

  test('texts of an older app get a place', () async {
    final folder = await useRealDatabases();
    final old = await openDatabase(
      p.join(folder, 'texts.db'),
      version: 2,
      onCreate: (db, _) async {
        await createTexts(db);
        await createTranslations(db);
        await db.insert('texts', {
          'id': 4,
          'title': 'Old',
          'opening': 'Old words',
          'language': 'hi-IN',
          'length': 900,
        });
      },
    );
    await old.close();
    final library = TextLibrary(TextsDatabase());
    await library.load();

    expect(library.shown.single.title, 'Old');
    expect(library.shown.single.languages, ['hi-IN']);
  });
}
