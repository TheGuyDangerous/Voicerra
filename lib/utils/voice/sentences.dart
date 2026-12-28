import 'package:voicerra/models/text_piece.dart';

const int _shortest = 40;
final RegExp _sentenceEnd = RegExp(r'[.!?…]+["”’)]*\s+|[।॥。！？]+\s*|\n+');
final RegExp _pause = RegExp(r'[,;:،、，]\s*');
final RegExp _words = RegExp(r'[\p{L}\p{N}]', unicode: true);

List<TextPiece> sentencesOf(String text, {int longest = 200}) {
  final pieces = <TextPiece>[];
  int start = 0;
  final ends = [for (final m in _sentenceEnd.allMatches(text)) m.end];
  for (final end in {...ends, text.length}) {
    while (end - start > longest) {
      final cut = _cut(text, start, longest);
      pieces.add(TextPiece(start, cut));
      start = cut;
    }
    if (end - start < _shortest && end < text.length) continue;
    pieces.add(TextPiece(start, end));
    start = end;
  }
  return [
    for (final piece in pieces)
      if (text.substring(piece.start, piece.end).contains(_words)) piece,
  ];
}

int _cut(String text, int start, int longest) {
  final part = text.substring(start, start + longest);
  final pauses = _pause.allMatches(part).where((m) => m.end > _shortest);
  if (pauses.isNotEmpty) return start + pauses.last.end;
  final space = part.lastIndexOf(' ');
  if (space > 0) return start + space + 1;
  final isSplitLetter = part.codeUnitAt(longest - 1) & 0xFC00 == 0xD800;
  return start + longest - (isSplitLetter ? 1 : 0);
}
