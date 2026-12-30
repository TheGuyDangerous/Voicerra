import 'package:voicerra/utils/hinglish/common_words.dart';
import 'package:voicerra/utils/hinglish/english_words.dart';
import 'package:voicerra/utils/hinglish/roman_word.dart';

final RegExp _hindi = RegExp(r'[\u0900-\u0963\u0970-\u097f\u200c\u200d]+');
final RegExp _digit = RegExp(r'[\u0966-\u096f]');
final RegExp _start = RegExp(r'(^|[.?!]\s+)([a-z])');
const Map<String, String> _dotted = {
  ...{'\u095c': '\u0921\u093c', '\u095d': '\u0922\u093c'},
  ...{'\u095b': '\u091c\u093c', '\u095e': '\u092b\u093c'},
  ...{'\u0958': '\u0915\u093c', '\u0959': '\u0916\u093c'},
  ...{'\u095a': '\u0917\u093c'},
};

String hinglish(String text) {
  return text
      .replaceAll(RegExp('[।॥]'), '.')
      .replaceAllMapped(_digit, (match) => '${match[0]!.codeUnitAt(0) - 0x966}')
      .replaceAllMapped(_hindi, (match) => _word(match[0]!))
      .replaceAllMapped(_start, (m) => '${m[1]}${m[2]!.toUpperCase()}');
}

String _word(String word) {
  String plain = word.replaceAll(RegExp(r'[\u200c\u200d]'), '');
  _dotted.forEach((one, two) => plain = plain.replaceAll(one, two));
  return commonWords[plain] ?? englishWords[plain] ?? romanWord(plain);
}
