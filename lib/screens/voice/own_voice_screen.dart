import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/own_voice_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/speech_engine.dart';

class OwnVoiceScreen extends StatefulWidget {
  final SpeechEngine? engine;
  final Microphone? microphone;
  final ModelDownloads? downloads;

  const OwnVoiceScreen({
    super.key,
    this.engine,
    this.microphone,
    this.downloads,
  });

  @override
  State<OwnVoiceScreen> createState() => OwnVoiceScreenState();
}
