import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/voice/hindi_text.dart';
import 'package:voicerra/services/voice/word_pieces.dart';

void main() {
  List<int> piece(String text, double score) {
    final letters = utf8.encode(text);
    final number = ByteData(4)..setFloat32(0, score, Endian.little);
    final fields = [
      ...[10, letters.length, ...letters],
      ...[21, ...number.buffer.asUint8List()],
    ];
    return [10, fields.length, ...fields];
  }

  test('joins letters in the order of the scores', () {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/words')
      ..writeAsBytesSync([
        ...piece('<unk>', 0),
        ...piece('▁क', -1),
        ...piece('ल', -9),
        ...piece('▁कल', -2),
        ...piece('▁', -9),
      ]);

    expect(WordPieces(file.path).encode('कल  कल xy ल'), [3, 3, 4, 0, 4, 2]);
  });

  test('prepares Hindi for the model', () {
    expect(plainHindi('फ\u093cोन, \u095eोन।'), 'फ\u093cोन फ\u093cोन');
  });
}
