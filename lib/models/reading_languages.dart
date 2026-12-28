import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';

const Set<String> _notRead = {'zh', 'nb'};

final List<SpokenLanguage> readingLanguages = [
  for (final language in spokenLanguages)
    if (!_notRead.contains(language.shortCode.toLowerCase())) language,
  const SpokenLanguage('el-GR', 'Greek', 'Ελληνικά'),
  const SpokenLanguage('id-ID', 'Indonesian', 'Bahasa Indonesia'),
  const SpokenLanguage('lv-LV', 'Latvian', 'Latviešu'),
  const SpokenLanguage('lt-LT', 'Lithuanian', 'Lietuvių'),
  const SpokenLanguage('sl-SI', 'Slovenian', 'Slovenščina'),
]..sort((a, b) => a.name.compareTo(b.name));

SpokenLanguage? readingLanguage(String code) => readingLanguages
    .where((language) => language.shortCode.toLowerCase() == code)
    .firstOrNull;
