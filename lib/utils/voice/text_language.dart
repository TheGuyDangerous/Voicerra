final Map<String, RegExp> _letters = {
  'hi': RegExp('[\u0900-\u097f]'),
  'ar': RegExp('[\u0600-\u06ff]'),
  'ja': RegExp('[\u3040-\u30ff]'),
  'zh': RegExp('[\u4e00-\u9fff]'),
  'ko': RegExp('[\uac00-\ud7af]'),
  'el': RegExp('[\u0370-\u03ff]'),
  'uk': RegExp('[іїєґІЇЄҐ]'),
  'ru': RegExp('[\u0400-\u04ff]'),
  'vi': RegExp('[ăđơưĂĐƠƯ\u1ea0-\u1ef9]'),
};

const Set<String> _notLatin = {
  '',
  'AR',
  'BG',
  'HI',
  'JA',
  'KO',
  'NB',
  'RU',
  'UK',
  'ZH',
};

String languageOf(String text, {String spoken = ''}) {
  for (final MapEntry(key: language, value: letters) in _letters.entries) {
    if (letters.allMatches(text).length * 10 > text.length) return language;
  }
  final isVietnamese = _letters['vi']!.allMatches(text).length > 2;
  if (isVietnamese) return 'vi';
  return _notLatin.contains(spoken) ? 'en' : spoken.toLowerCase();
}
