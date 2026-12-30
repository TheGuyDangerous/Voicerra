import 'dart:ffi';

import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/services/models/tiny_pack.dart';

final bool canUseTinyAsr = Abi.current() != Abi.androidArm;

final List<SpokenLanguage> tinyLanguages = [
  for (final pack in tinyPacks) ...pack.languages,
]..sort(_byName);

final Map<String, List<SpokenLanguage>> tinyLanguageGroups = {
  'Indian languages': tinyLanguages.where(_isIndian).toList(),
  'Other languages': tinyLanguages
      .where((language) => language != hinglishLanguage && !_isIndian(language))
      .toList(),
};

TinyPack tinyPackOf(String code) =>
    tinyPacks.firstWhere((pack) => pack.codes.containsKey(code));

int _byName(SpokenLanguage a, SpokenLanguage b) => a.name.compareTo(b.name);

bool _isIndian(SpokenLanguage language) =>
    language.code == 'hi-IN' || indianLanguages.contains(language);
