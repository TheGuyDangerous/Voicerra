import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/made_audio/audio_actions.dart';
import 'package:voicerra/widgets/made_audio/share_button.dart';
import 'package:voicerra/widgets/made_audio/studio/audio_stage.dart';
import 'package:voicerra/widgets/made_audio/studio/export_card.dart';

class StudioAudio extends StatelessWidget {
  final MadeAudio audio;
  final AudioPlayerController player;
  final AudioFormat format;
  final AudioActions actions;

  const StudioAudio({
    super.key,
    required this.audio,
    required this.player,
    required this.format,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PageFrame(
      title: 'Your audio',
      button: ShareButton(onTap: actions.onShare),
      children: [
        AudioStage(audio: audio, player: player, onDelete: actions.onDelete),
        ExportCard(
          format: format,
          bytes: audio.sizeAs(format),
          onFormat: actions.onFormat,
          onSave: actions.onSave,
        ),
        StudioCard(
          child: SelectableText(
            audio.text,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
          ),
        ),
      ],
    );
  }
}
