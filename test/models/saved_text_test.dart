import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';

void main() {
  SavedText textOf(List<(String, String)> pieces, {String title = ''}) {
    return SavedText.fromPieces(
      [
        for (final (words, language) in pieces)
          SpeechPiece(
            text: words,
            start: Duration.zero,
            end: Duration.zero,
            language: language,
          ),
      ],
      id: 1,
      title: title,
      length: Duration.zero,
    );
  }

  test('a talk is named after its first words', () {
    final text = textOf([('Today we will talk about momentum and force.', '')]);

    expect(text.heading, 'Today we will talk about');
    expect(text.rest, 'momentum and force.');
  });

  test('short words and scripts without spaces work too', () {
    expect(textOf([('One.', '')]).heading, 'One.');
    expect(textOf([('One.', '')]).rest, '');
    expect(textOf([('今天天气很好' * 10, '')]).heading, hasLength(32));
  });

  test('all languages are kept, the most spoken one first', () {
    final text = textOf([
      ('Hello.', 'en-US'),
      ('आज हम संवेग के बारे में बात करेंगे।', 'hi-IN'),
      ('Unknown words, a lot of them, but without a language.', ''),
    ]);

    expect(text.language, 'hi-IN');
    expect(text.languages, ['hi-IN', 'en-US']);
    expect(SavedText.fromRow(text.toRow()).languages, text.languages);
  });
}
