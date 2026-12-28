import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/texts/text_library.dart';

ListeningController phoneListening() => ListeningController(
  engine: phoneSpeech,
  microphone: Microphone(),
  library: TextLibrary.instance,
);
