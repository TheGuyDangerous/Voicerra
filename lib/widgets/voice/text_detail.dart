import 'package:voicerra/models/reading_languages.dart';
import 'package:voicerra/screens/voice/voice_text.dart';
import 'package:voicerra/utils/format.dart';

String textDetail(VoiceText text) {
  if (text.isEmpty) return 'Any length, 31 languages';
  final language = readingLanguage(text.language)?.name ?? 'Chinese';
  final length = formatTime(text.length);
  return '$language, ${text.words} words, about $length';
}
