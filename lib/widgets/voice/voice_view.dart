import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice_work.dart';
import 'package:voicerra/screens/transcribe/file_transcriber.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/voice/calm/calm_voice.dart';
import 'package:voicerra/widgets/voice/studio/studio_voice.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class VoiceView extends StatelessWidget {
  final VoiceController controller;
  final AudioMaker maker;
  final FileTranscriber writer;
  final VoiceActions actions;

  const VoiceView({
    super.key,
    required this.controller,
    required this.maker,
    required this.writer,
    required this.actions,
  });

  VoiceWork? get _work {
    final written = writer.progress;
    if (written != null) return VoiceWork('Writing the words', written);
    final made = maker.progress;
    return made == null ? null : VoiceWork('Making the audio', made);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, maker, writer]),
      builder: (context, _) => ByLook(
        calm: CalmVoice(controller: controller, work: _work, actions: actions),
        studio: StudioVoice(
          controller: controller,
          work: _work,
          actions: actions,
        ),
      ),
    );
  }
}
