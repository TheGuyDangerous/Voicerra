import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/voice/reading_pieces.dart';

void main() {
  List<String> cut(String text) => [
    for (final piece in readingPiecesOf(text))
      text.substring(piece.start, piece.end),
  ];

  test('starts with a short part and keeps every letter', () {
    const text =
        'The train was late, but we still reached the city, and then we '
        'walked to the old market near the river, which was closed that day. '
        'The meeting starts at nine, so please bring your notes and a pen.';
    final parts = cut(text);

    expect(parts.first, 'The train was late, ');
    expect(parts.last, startsWith('The meeting'));
    expect(parts.join(), text);
  });

  test('leaves short sentences and numbers whole', () {
    expect(cut('Good morning, how are you?'), hasLength(1));
    expect(cut('${'The whole house costs about ' * 2}5,000 a month.'), [
      '${'The whole house costs about ' * 2}5,000 a month.',
    ]);
    expect(cut('...'), isEmpty);
  });
}
