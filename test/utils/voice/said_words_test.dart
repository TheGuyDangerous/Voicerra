import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/consent_text.dart';
import 'package:voicerra/utils/voice/said_words.dart';

void main() {
  final english = ConsentText.english.sentence();
  final hindi = ConsentText.hindi.sentence();

  test('accepts a sentence with a misheard name', () {
    final heard = english
        .replaceAll('Voicerra', 'voice era')
        .replaceAll('sample', 'samples');

    expect(SaidWords.of(english, heard).isEnough, isTrue);
    expect(SaidWords.of(hindi, hindi.replaceAll('़', '')).isEnough, isTrue);
  });

  test('refuses other words and a missing end', () {
    final start = english.split(' ').take(25).join(' ');

    expect(SaidWords.of(english, start).isEnough, isFalse);
    expect(SaidWords.of(english, 'Hello my friend').isEnough, isFalse);
    expect(SaidWords.of(english, hindi).isEnough, isFalse);
    expect(SaidWords.of(english, '').isEnough, isFalse);
  });

  test('follows the reader', () {
    expect(SaidWords.of(english, 'This is my own').reached, 4);
    expect(SaidWords.of(english, english).reached, greaterThan(30));
  });
}
