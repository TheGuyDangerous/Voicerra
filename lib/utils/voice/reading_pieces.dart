import 'package:voicerra/models/text_piece.dart';
import 'package:voicerra/utils/voice/sentences.dart';

const int _worthCutting = 60;
const int _firstPart = 18;
const int _leastLeft = 18;
final RegExp _pause = RegExp(r'[,;:،]\s+|[、，；：]\s*');

List<TextPiece> readingPiecesOf(String text) {
  final sentences = sentencesOf(text);
  if (sentences.isEmpty) return sentences;
  final end = sentences.first.end;
  final parts = <TextPiece>[];
  int start = sentences.first.start;
  int shortest = _firstPart;
  while (end - start >= _worthCutting) {
    final pauses = _pause
        .allMatches(text.substring(start, end))
        .map((pause) => start + pause.end)
        .where((cut) => cut - start >= shortest && end - cut >= _leastLeft);
    if (pauses.isEmpty) break;
    parts.add(TextPiece(start, pauses.first));
    start = pauses.first;
    shortest *= 2;
  }
  return [...parts, TextPiece(start, end), ...sentences.skip(1)];
}
