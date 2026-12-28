import 'package:voicerra/models/voice.dart';

class VoiceLine {
  final String text;
  final String language;
  final Voice voice;

  const VoiceLine({
    required this.text,
    required this.language,
    required this.voice,
  });
}
