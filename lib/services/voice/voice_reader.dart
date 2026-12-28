import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice_line.dart';

abstract class VoiceReader {
  Future<Sound> read(VoiceLine line);
  void close();
}
