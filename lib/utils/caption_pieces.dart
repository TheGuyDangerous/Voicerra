import 'package:characters/characters.dart';
import 'package:voicerra/models/speech_piece.dart';

const int _mostLetters = 80;
final RegExp _words = RegExp(r'\S+\s*');

List<SpeechPiece> captionPieces(List<SpeechPiece> pieces) => [
  for (final piece in pieces) ..._captionsOf(piece),
];

List<SpeechPiece> _captionsOf(SpeechPiece piece) {
  final lines = _linesOf(piece.text);
  final letters = lines.fold(0, (sum, line) => sum + line.length);
  final length = piece.end - piece.start;
  final captions = <SpeechPiece>[];
  int before = 0;
  for (final line in lines) {
    final from = length * (before / letters);
    before += line.length;
    captions.add(
      SpeechPiece(
        text: line.trim(),
        start: piece.start + from,
        end: piece.start + length * (before / letters),
        language: piece.language,
      ),
    );
  }
  return captions;
}

List<String> _linesOf(String text) {
  final lines = <String>[];
  String line = '';
  for (final match in _words.allMatches(text)) {
    for (final part in _shortParts(match[0]!)) {
      if (line.isNotEmpty && line.length + part.trim().length > _mostLetters) {
        lines.add(line);
        line = '';
      }
      line += part;
    }
  }
  return [...lines, if (line.trim().isNotEmpty) line];
}

Iterable<String> _shortParts(String word) sync* {
  Characters rest = word.characters;
  while (rest.length > _mostLetters ~/ 2) {
    yield '${rest.take(_mostLetters ~/ 2)}';
    rest = rest.skip(_mostLetters ~/ 2);
  }
  yield '$rest';
}
