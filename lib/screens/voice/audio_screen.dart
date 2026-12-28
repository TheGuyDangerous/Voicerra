import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_screen_state.dart';

class AudioScreen extends StatefulWidget {
  final MadeAudio audio;
  final Duration start;
  final bool startsPlaying;

  const AudioScreen({
    super.key,
    required this.audio,
    this.start = Duration.zero,
    this.startsPlaying = false,
  });

  @override
  State<AudioScreen> createState() => AudioScreenState();
}
