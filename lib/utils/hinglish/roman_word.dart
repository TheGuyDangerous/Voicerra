import 'package:voicerra/utils/hinglish/hindi_syllables.dart';
import 'package:voicerra/utils/hinglish/syllable.dart';

const Map<String, String> _long = {'ा': 'aa', 'ी': 'ee', 'ू': 'oo'};
const Set<String> _lips = {'p', 'ph', 'b', 'bh', 'm'};

String romanWord(String word) {
  final syllables = hindiSyllables(word);
  final spoken = syllables.where((syllable) => !syllable.isSilent).length;
  final roman = StringBuffer();
  for (final (index, syllable) in syllables.indexed) {
    final next = index + 1 < syllables.length ? syllables[index + 1] : null;
    roman.write(_consonant(syllable, isFirst: index == 0));
    roman.write(_vowel(syllable, word, isOnly: spoken == 1, next: next));
    if (syllable.isNasal) {
      roman.write(_lips.contains(next?.consonant) ? 'm' : 'n');
    }
  }
  return '$roman'
      .replaceAll('chchh', 'cch')
      .replaceAll(RegExp(r'ie$'), 'iye')
      .replaceAll('jny', 'gy');
}

String _consonant(Syllable syllable, {required bool isFirst}) {
  const wide = {null, 'a', 'ai'};
  final isWide = isFirst && wide.contains(syllable.vowel);
  return syllable.consonant == 'v' && isWide ? 'w' : syllable.consonant;
}

String _vowel(
  Syllable syllable,
  String word, {
  required bool isOnly,
  required Syllable? next,
}) {
  final vowel = syllable.vowel ?? 'a';
  if (!isOnly || next == null || syllable.isSilent) return vowel;
  for (final MapEntry(key: sign, value: long) in _long.entries) {
    if (word.contains(sign)) return long;
  }
  return vowel;
}
