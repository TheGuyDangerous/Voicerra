import 'dart:io';

import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/speech/letters_language.dart';

final RegExp languageTag = RegExp(r'\s*<([a-z]{2,3})_[A-Z]{2}>\s*');

final Map<String, RegExp> _scripts = {
  'hi-IN': RegExp(r'\p{Script=Devanagari}', unicode: true),
  'ja-JP': RegExp(r'[\p{Script=Hiragana}\p{Script=Katakana}]', unicode: true),
  'ko-KR': RegExp(r'\p{Script=Hangul}', unicode: true),
  'zh-CN': RegExp(r'\p{Script=Han}', unicode: true),
  'ar-AR': RegExp(r'\p{Script=Arabic}', unicode: true),
};

String readableTags(String tokens) {
  final words = File(tokens).readAsStringSync();
  final tag = RegExp(r'^<([a-z]{2,3})-([A-Z]{2})>', multiLine: true);
  final path = '$tokens.tags';
  File(path).writeAsStringSync(
    words.replaceAllMapped(tag, (match) => '<${match[1]}_${match[2]}>'),
  );
  return path;
}

String withoutTags(String text) => text.replaceAll(languageTag, ' ').trim();

String taggedLanguage(RegExpMatch tag) {
  final name = tag[1] == 'nn' ? 'nb' : tag[1];
  for (final language in spokenLanguages) {
    if (language.code.startsWith('$name-')) return language.code;
  }
  return '';
}

String foundLanguage(String text) {
  for (final MapEntry(key: code, value: letters) in _scripts.entries) {
    if (letters.hasMatch(text)) return code;
  }
  return languageOfLetters(text);
}
