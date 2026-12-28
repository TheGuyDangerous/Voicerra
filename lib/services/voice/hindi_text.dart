const Map<String, String> _splitLetters = {
  '\u0958': '\u0915\u093c',
  '\u0959': '\u0916\u093c',
  '\u095a': '\u0917\u093c',
  '\u095b': '\u091c\u093c',
  '\u095c': '\u0921\u093c',
  '\u095d': '\u0922\u093c',
  '\u095e': '\u092b\u093c',
  '\u095f': '\u092f\u093c',
};

String plainHindi(String text) {
  return text
      .replaceAllMapped(
        RegExp('[\u0958-\u095f]'),
        (match) => _splitLetters[match[0]]!,
      )
      .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true), ' ')
      .trim();
}
