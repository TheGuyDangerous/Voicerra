import 'package:voicerra/models/voice.dart';
import 'package:voicerra/models/voice_kind.dart';

class VoiceOrder {
  final String title;
  final String text;
  final String language;
  final Voice voice;

  const VoiceOrder({
    required this.title,
    required this.text,
    required this.language,
    required this.voice,
  });

  VoiceKind? kind({required bool canReadHindi}) {
    if (!voice.isOwn) return VoiceKind.ready;
    if (language == 'en') return VoiceKind.english;
    if (language == 'hi' && canReadHindi) return VoiceKind.hindi;
    return null;
  }
}
