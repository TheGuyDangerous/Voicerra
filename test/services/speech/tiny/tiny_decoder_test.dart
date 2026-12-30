import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/tiny_word.dart';
import 'package:voicerra/services/speech/tiny/tiny_decoder.dart';
import 'package:voicerra/services/speech/tiny/tiny_stream.dart';

class FakeStream implements TinyStream {
  TinyResult next = (done: [], open: []);

  @override
  TinyResult hear(Float32List samples) => next;

  @override
  TinyResult finish() => next;

  @override
  void close() {}
}

List<TinyWord> words(String text, {int from = 0, bool isJoined = false}) => [
  for (final (index, word) in text.split(' ').indexed)
    TinyWord(
      word,
      start: Duration(seconds: from + index),
      end: Duration(seconds: from + index + 1),
      isJoined: isJoined,
    ),
];

void main() {
  final second = Float32List(16000);
  late FakeStream stream;

  setUp(() => stream = FakeStream());

  test('cuts the words into sentences', () {
    final decoder = TinyDecoder(stream, 'en-US');
    stream.next = (done: words('It rains. We'), open: words('go', from: 3));

    final update = decoder.hear(second);

    expect(update.position, const Duration(seconds: 1));
    expect(update.pieces.single.text, 'It rains.');
    expect(update.pieces.single.end, const Duration(seconds: 2));
    expect(update.text, 'We go');
    stream.next = (done: words('go...', from: 3), open: []);
    expect(decoder.finish().pieces.single.text, 'We go');
  });

  test('a long silence ends a sentence', () {
    final decoder = TinyDecoder(stream, 'en-US');
    stream.next = (done: [...words('One'), ...words('Two', from: 5)], open: []);

    expect(decoder.finish().pieces.map((piece) => piece.text), ['One', 'Two']);
  });

  test('writes Hinglish, also while you speak', () {
    final decoder = TinyDecoder(stream, 'hi-Latn');
    stream.next = (done: [], open: words('मैं office में'));

    expect(decoder.hear(second).text, 'Main office mein');
    expect(decoder.hear(second).language, 'hi-Latn');
  });

  test('Chinese has no spaces', () {
    final decoder = TinyDecoder(stream, 'zh-CN');
    stream.next = (done: words('这 是。', isJoined: true), open: []);

    expect(decoder.finish().pieces.single.text, '这是。');
  });
}
