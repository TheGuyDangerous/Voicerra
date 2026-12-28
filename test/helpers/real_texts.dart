import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/texts/text_library.dart';

Future<String> useRealDatabases() async {
  final folder = Directory.systemTemp.createTempSync('voicerra');
  addTearDown(() => folder.deleteSync(recursive: true));
  databaseFactory = databaseFactoryFfiNoIsolate;
  await databaseFactory.setDatabasesPath(folder.path);
  return folder.path;
}

List<SpeechPiece> piecesOf(List<String> sentences) => [
  for (final (second, text) in sentences.indexed)
    SpeechPiece(
      text: text,
      start: Duration(seconds: second),
      end: Duration(seconds: second + 1),
      language: 'en-US',
    ),
];

Future<SavedText> saveText(TextLibrary library, List<String> sentences) async {
  final pieces = piecesOf(sentences);
  final text = SavedText.fromPieces(
    pieces,
    id: 1,
    title: '',
    length: Duration(seconds: pieces.length),
  );
  await library.save(text, pieces);
  return text;
}
