import 'package:voicerra/models/languages_a_to_k.dart';
import 'package:voicerra/models/languages_l_to_z.dart';
import 'package:voicerra/models/spoken_language.dart';

const List<SpokenLanguage> translationLanguages = [
  ...languagesAToK,
  ...languagesLToZ,
];

const Set<String> _indianCodes = {
  'as',
  'bn',
  'gu',
  'hi',
  'kn',
  'ml',
  'mr',
  'ne',
  'or',
  'pa',
  'sa',
  'sd',
  'ta',
  'te',
  'ur',
};

final List<SpokenLanguage> indianLanguages = translationLanguages
    .where((language) => _indianCodes.contains(language.code))
    .toList();

SpokenLanguage? translationLanguageOf(String code) =>
    translationLanguages.where((language) => language.code == code).firstOrNull;
