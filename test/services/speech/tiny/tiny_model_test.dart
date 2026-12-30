import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/tiny_pack.dart';
import 'package:voicerra/services/speech/tiny/tiny_model.dart';

void main() {
  test('the library says why a file cannot be used', () {
    final folder = Directory.systemTemp.createTempSync('tiny');
    addTearDown(() => folder.deleteSync(recursive: true));
    for (final name in [tinyModelFile, tinyVoiceFile]) {
      File('${folder.path}/$name').writeAsBytesSync(gzip.encode([1, 2, 3]));
    }

    expect(() => TinyModel.load(folder.path), throwsStateError);
  });
}
