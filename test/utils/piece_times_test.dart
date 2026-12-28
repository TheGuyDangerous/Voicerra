import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/utils/piece_times.dart';

void main() {
  Duration at(int second) => Duration(seconds: second);
  SpeechPiece piece(String text, int start, int end) =>
      SpeechPiece(text: text, start: at(start), end: at(end));

  final pieces = [
    piece('One', 0, 4),
    piece('Two.', 5, 9),
    piece('Three', 10, 20),
  ];

  test('finds the piece that is heard', () {
    expect(pieceAt(pieces, at(0)), 0);
    expect(pieceAt(pieces, at(7)), 1);
    expect(pieceAt(pieces, at(90)), 2);
    expect(pieceAt([piece('Late', 3, 5)], at(1)), -1);
  });

  test('a letter is somewhere between start and end', () {
    expect(timeOfLetter(pieces[1], 0), at(5));
    expect(timeOfLetter(pieces[1], 2), at(7));
    expect(timeOfLetter(pieces[1], 99), at(9));
    expect(timeOfLetter(piece('', 3, 5), 0), at(3));
  });

  test('a cut moves pieces and marks along', () {
    final cut = trimPieces(pieces, at(6), at(17));

    expect([for (final piece in cut) piece.text], ['Two.', 'Three']);
    expect((cut.first.start, cut.first.end), (at(0), at(3)));
    expect((cut.last.start, cut.last.end), (at(4), at(11)));
    expect(trimMarks([at(2), at(8), at(19)], at(6), at(17)), [at(2)]);
  });
}
