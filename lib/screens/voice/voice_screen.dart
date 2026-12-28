import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/screens/voice/voice_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/voice/voice_engine.dart';

class VoiceScreen extends StatefulWidget {
  final SourceText? source;
  final VoiceEngine? engine;
  final SpeechEngine? speech;
  final ModelDownloads? downloads;

  const VoiceScreen({
    super.key,
    this.source,
    this.engine,
    this.speech,
    this.downloads,
  });

  @override
  State<VoiceScreen> createState() => VoiceScreenState();
}
