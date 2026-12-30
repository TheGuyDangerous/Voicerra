import 'package:voicerra/utils/hinglish/roman_letters.dart';
import 'package:voicerra/utils/hinglish/syllable.dart';

const String _silent = '्';
const String _dot = '़';

List<Syllable> hindiSyllables(String word) {
  final syllables = <Syllable>[];
  for (int i = 0; i < word.length; i++) {
    final letter = word[i];
    final isDotted = i + 1 < word.length && word[i + 1] == _dot;
    final consonant =
        (isDotted ? romanDottedConsonants[letter] : null) ??
        romanConsonants[letter];
    if (consonant != null) {
      syllables.add(Syllable(consonant));
    } else if (romanVowels[letter] case final vowel?) {
      syllables.add(Syllable('', vowel));
    } else if (syllables.isEmpty) {
      continue;
    } else if (letter == _silent) {
      syllables.last.vowel = '';
    } else if (letter == 'ं' || letter == 'ँ') {
      syllables.last.isNasal = true;
    } else {
      syllables.last.vowel = romanVowelSigns[letter] ?? syllables.last.vowel;
    }
  }
  _dropUnspoken(syllables);
  return syllables;
}

void _dropUnspoken(List<Syllable> syllables) {
  final last = syllables.length - 1;
  if (last < 1) return;
  final needsVowel =
      syllables[last - 1].isSilent &&
      const {'r', 'y', 'v'}.contains(syllables[last].consonant);
  if (syllables[last].canLoseVowel && !needsVowel) syllables[last].vowel = '';
  for (int i = last - 1; i > 0; i--) {
    if (!syllables[i].canLoseVowel) continue;
    if (syllables[i - 1].isSilent || syllables[i + 1].isSilent) continue;
    syllables[i].vowel = '';
  }
}
