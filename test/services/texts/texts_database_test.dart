import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/texts/texts_database.dart';

void main() {
  late TextsDatabase database;

  setUp(() async {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    databaseFactory = databaseFactoryFfiNoIsolate;
    await databaseFactory.setDatabasesPath(folder.path);
    database = TextsDatabase();
  });

  SpeechPiece piece(String text, int second) => SpeechPiece(
    text: text,
    start: Duration(seconds: second),
    end: Duration(seconds: second + 1),
    language: 'hi-IN',
  );

  Future<void> save(int id, List<SpeechPiece> pieces, {int from = 0}) {
    final text = SavedText.fromPieces(
      pieces,
      id: id,
      title: '',
      length: const Duration(seconds: 9),
    );
    return database.save(text, pieces, from);
  }

  Future<List<String>> wordsOf(int id) async {
    final pieces = await database.readPieces(id);
    return [for (final piece in pieces) piece.text];
  }

  test('keeps texts with their pieces, the newest first', () async {
    await save(1, [piece('One.', 0), piece('Two.', 3)]);
    await save(2, [piece('Later.', 0)]);

    final texts = await database.readTexts();
    expect([for (final text in texts) text.id], [2, 1]);
    expect(texts.last.opening, 'One. Two.');
    expect(texts.last.language, 'hi-IN');
    final last = (await database.readPieces(1)).last;
    expect(last.start, const Duration(seconds: 3));
    expect(last.language, 'hi-IN');
  });

  test('a later save replaces the unfinished words', () async {
    await save(1, [piece('One.', 0), piece('An unfin', 3)]);
    await save(1, [piece('One.', 0), piece('An unfinished one.', 3)], from: 1);
    expect(await wordsOf(1), ['One.', 'An unfinished one.']);

    await save(1, [piece('One.', 0)]);
    expect(await wordsOf(1), ['One.']);
  });

  test('deletes a text and its pieces', () async {
    await save(1, [piece('One.', 0)]);
    await database.delete(1);

    expect(await database.readTexts(), isEmpty);
    expect(await wordsOf(1), isEmpty);
  });
}
