import 'package:voicerra/services/speech/language_tags.dart';
import 'package:voicerra/services/speech/spoken_part.dart';

const int _fewestWords = 3;
final RegExp _latin = RegExp(r'\p{Script=Latin}', unicode: true);
final RegExp _letter = RegExp(r'\p{L}', unicode: true);
final RegExp _word = RegExp(
  r'[\p{Script=Han}\p{Script=Hiragana}\p{Script=Katakana}]|\S+',
  unicode: true,
);

List<SpokenPart> spokenParts(String text) {
  final parts = <SpokenPart>[];
  int from = 0;
  for (final tag in languageTag.allMatches(text)) {
    _addSentence(parts, text.substring(from, tag.start), taggedLanguage(tag));
    from = tag.end;
  }
  _addSentence(parts, text.substring(from), '');
  return parts;
}

void _addSentence(List<SpokenPart> parts, String sentence, String tagged) {
  final runs = _byLetters(sentence);
  for (final (number, run) in runs.indexed) {
    final isLast = number == runs.length - 1;
    final language = isLast && tagged.isNotEmpty ? tagged : foundLanguage(run);
    final last = parts.isEmpty ? null : parts.last;
    if (last == null || last.language != language) {
      parts.add(SpokenPart(run, language));
    } else {
      parts.last = SpokenPart('${last.text} $run', language);
    }
  }
}

List<String> _byLetters(String sentence) {
  final runs = <List<String>>[];
  bool? wasLatin;
  for (final word in sentence.trim().split(RegExp(r'\s+'))) {
    if (word.isEmpty) continue;
    final isLatin = _letter.hasMatch(word) ? _latin.hasMatch(word) : wasLatin;
    if (runs.isEmpty || (wasLatin != null && isLatin != wasLatin)) {
      runs.add([]);
    }
    runs.last.add(word);
    wasLatin = isLatin;
  }
  final joined = <String>[];
  for (final run in runs) {
    final words = run.join(' ');
    if (joined.isNotEmpty && (_isShort(words) || _isShort(joined.last))) {
      joined.last = '${joined.last} $words';
    } else {
      joined.add(words);
    }
  }
  return joined;
}

bool _isShort(String words) => _word.allMatches(words).length < _fewestWords;
