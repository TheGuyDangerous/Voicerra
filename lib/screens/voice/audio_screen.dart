import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_screen_state.dart';

class AudioScreen extends StatefulWidget {
  final MadeAudio audio;
  final bool startsPlaying;

  const AudioScreen({
    super.key,
    required this.audio,
    this.startsPlaying = false,
  });

  @override
  State<AudioScreen> createState() => AudioScreenState();
}
