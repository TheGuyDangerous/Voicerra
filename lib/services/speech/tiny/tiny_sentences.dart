import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/tiny_word.dart';

class TinySentences {
  static const Duration _longestGap = Duration(seconds: 2);
  static final RegExp _end = RegExp(r'[.?!。？！।]$');
  static final RegExp _cut = RegExp(r'\s*(\.\.\.|…)$');

  final String language;
  final String Function(String text) write;
  final List<TinyWord> _words = [];

  TinySentences(this.language, this.write);

  List<SpeechPiece> add(List<TinyWord> words) {
    final pieces = <SpeechPiece>[];
    for (final word in words) {
      final isLate =
          _words.isNotEmpty && word.start - _words.last.end > _longestGap;
      if (isLate) pieces.addAll(end());
      _words.add(word);
      if (_end.hasMatch(word.text) && !_cut.hasMatch(word.text)) {
        pieces.addAll(end());
      }
    }
    return pieces;
  }

  String textWith(List<TinyWord> open) => _write([..._words, ...open]);

  List<SpeechPiece> end() {
    final text = _write(_words);
    if (text.isEmpty) return [];
    final piece = SpeechPiece(
      text: text,
      start: _words.first.start,
      end: _words.last.end,
      language: language,
    );
    _words.clear();
    return [piece];
  }

  String _write(List<TinyWord> words) =>
      write(joinTinyWords(words).replaceFirst(_cut, ''));
}
