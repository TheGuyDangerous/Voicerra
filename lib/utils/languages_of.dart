import 'package:voicerra/models/speech_piece.dart';

const int _clearLetters = 24;

List<String> languagesOf(Iterable<SpeechPiece> pieces) {
  final letters = <String, int>{};
  int all = 0;
  for (final piece in pieces) {
    if (piece.language.isEmpty) continue;
    all += piece.text.length;
    letters[piece.language] =
        (letters[piece.language] ?? 0) + piece.text.length;
  }
  letters.removeWhere((_, count) => count < _clearLetters && count * 10 < all);
  final codes = letters.keys.toList();
  return codes..sort((a, b) => letters[b]!.compareTo(letters[a]!));
}
