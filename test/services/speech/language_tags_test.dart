import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/speech/language_tags.dart';
import 'package:voicerra/services/speech/spoken_parts.dart';

void main() {
  test('the tag of the model names the language and is not shown', () {
    const text = 'Hola a todos.<es_ES> Hasta luego.';

    expect(withoutTags(text), 'Hola a todos. Hasta luego.');
    expect(spokenParts(text).first.language, 'es-US');
    expect(spokenParts('Hei.<nn_NO>').single.language, 'nb-NO');
  });

  test('without a tag a clear script names the language', () {
    expect(foundLanguage('नमस्ते'), 'hi-IN');
    expect(foundLanguage('今日はいい天気'), 'ja-JP');
    expect(foundLanguage('今天天气很好'), 'zh-CN');
    expect(foundLanguage('Oh'), '');
  });

  test('the word list lets the tags through', () {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    final tokens = File('${folder.path}/tokens.txt')
      ..writeAsStringSync('<unk> 0\n<hi-IN> 1\n< 2\nword 3\n');

    final readable = File(readableTags(tokens.path)).readAsStringSync();

    expect(readable, '<unk> 0\n<hi_IN> 1\n< 2\nword 3\n');
  });
}
