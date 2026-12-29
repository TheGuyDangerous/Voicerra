import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/translation/translation_engine.dart';
import 'package:voicerra/utils/voice/sentences.dart';

const int _longest = 400;
const Set<String> _withoutSpaces = {
  'zh',
  'zh-TR',
  'yue',
  'ja',
  'th',
  'lo',
  'km',
  'my',
  'bo',
};

Future<String?> translatePiece(
  TranslationEngine engine,
  String text, {
  required SpokenLanguage to,
  required TranslationStop stop,
}) async {
  final sentences = sentencesOf(text, longest: _longest);
  if (sentences.isEmpty) return text;
  final translated = <String>[];
  for (final sentence in sentences) {
    final words = await engine.translate(
      text.substring(sentence.start, sentence.end),
      language: to.name,
      stop: stop,
    );
    if (words == null) return null;
    translated.add(words);
  }
  return translated.join(_withoutSpaces.contains(to.code) ? '' : ' ');
}
