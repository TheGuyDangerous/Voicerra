import 'package:voicerra/models/reading_languages.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/utils/format.dart';

String textDetail(VoiceController controller) {
  if (controller.isEmpty) return 'Any length, 31 languages';
  final language = readingLanguage(controller.language)?.name ?? 'Chinese';
  final length = formatTime(controller.length);
  return '$language, ${controller.words} words, about $length';
}
