import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/made_audio/audio_actions.dart';
import 'package:voicerra/widgets/made_audio/calm/calm_audio.dart';
import 'package:voicerra/widgets/made_audio/studio/studio_audio.dart';

class AudioView extends StatelessWidget {
  final MadeAudio audio;
  final AudioPlayerController player;
  final AudioFormat format;
  final AudioActions actions;

  const AudioView({
    super.key,
    required this.audio,
    required this.player,
    required this.format,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return ByLook(
      calm: CalmAudio(
        audio: audio,
        player: player,
        format: format,
        actions: actions,
      ),
      studio: StudioAudio(
        audio: audio,
        player: player,
        format: format,
        actions: actions,
      ),
    );
  }
}
