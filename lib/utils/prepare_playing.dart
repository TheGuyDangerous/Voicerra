import 'package:audio_session/audio_session.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';

Future<void> preparePlaying() async {
  if (MicrophoneTurn.instance.isRecording) throw const MicrophoneTaken();
  final session = await AudioSession.instance;
  await session.configure(const AudioSessionConfiguration.speech());
}
