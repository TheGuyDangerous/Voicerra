import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/voice/sentences.dart';

void main() {
  List<String> cut(String text) => [
    for (final piece in sentencesOf(text))
      text.substring(piece.start, piece.end),
  ];

  test('reads sentence by sentence and keeps numbers whole', () {
    const first = 'The train costs 5.20 today and it is never late. ';
    const second = 'यह वाक्य हिन्दी में लिखा गया है और यह काफ़ी लंबा है।';

    expect(cut('$first$second'), [first, second]);
  });

  test('puts short sentences together', () {
    expect(cut('Yes. No. Well, maybe tomorrow.'), hasLength(1));
  });

  test('cuts a long text without losing a letter', () {
    final text = 'one two, three four ' * 40;
    final pieces = cut(text);

    expect(pieces.join(), text);
    expect(pieces.every((piece) => piece.length <= 200), isTrue);
    expect(cut('अ' * 450).join(), 'अ' * 450);
  });

  test('has nothing to say about signs', () {
    expect(cut('... !!!'), isEmpty);
  });
}
