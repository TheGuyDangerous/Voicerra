import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/text_format.dart';
import 'package:voicerra/utils/subtitles.dart';

void main() {
  SpeechPiece piece(String text, {int from = 0, required int to}) =>
      SpeechPiece(
        text: text,
        start: Duration(milliseconds: from),
        end: Duration(milliseconds: to),
      );

  test('SRT numbers each caption and writes its times', () {
    final text = subtitles([
      piece('Hello.', from: 500, to: 2000),
      piece('Goodbye.', from: 3661250, to: 3662000),
    ], TextFormat.srt);

    expect(
      text,
      '1\n00:00:00,500 --> 00:00:02,000\nHello.\n\n'
      '2\n01:01:01,250 --> 01:01:02,000\nGoodbye.\n\n',
    );
  });

  test('VTT starts with its name and hides marks', () {
    final text = subtitles([piece('a < b & c', to: 2000)], TextFormat.vtt);

    expect(
      text,
      'WEBVTT\n\n1\n00:00:00.000 --> 00:00:02.000\na &lt; b &amp; c\n\n',
    );
  });

  test('a long talk is cut into short captions without a gap', () {
    final long = List.filled(40, 'seven77').join(' ');
    final captions = subtitles(
      [piece(long, to: 20000)],
      TextFormat.srt,
    ).trim().split('\n\n').map((caption) => caption.split('\n')).toList();

    expect(captions, hasLength(4));
    expect(captions.every((caption) => caption[2].length <= 80), isTrue);
    expect(captions.map((caption) => caption[2]).join(' '), long);
    expect(captions[0][1].split(' --> ')[1], captions[1][1].split(' --> ')[0]);
    expect(captions.last[1], endsWith('00:00:20,000'));
  });

  test('a script without spaces is cut too', () {
    final text = subtitles([piece('今天天气很好' * 30, to: 9000)], TextFormat.srt);

    expect(text.split('\n').every((line) => line.length <= 80), isTrue);
  });
}
