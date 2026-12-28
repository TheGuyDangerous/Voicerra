import 'package:voicerra/models/languages_a_to_k.dart';
import 'package:voicerra/models/languages_l_to_z.dart';
import 'package:voicerra/models/spoken_language.dart';

const List<SpokenLanguage> translationLanguages = [
  ...languagesAToK,
  ...languagesLToZ,
];

SpokenLanguage? translationLanguageOf(String code) =>
    translationLanguages.where((language) => language.code == code).firstOrNull;
