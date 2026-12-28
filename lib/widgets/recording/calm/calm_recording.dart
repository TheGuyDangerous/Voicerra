import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/made_audio/calm/audio_dock.dart';
import 'package:voicerra/widgets/made_audio/calm/player_button.dart';
import 'package:voicerra/widgets/made_audio/share_button.dart';
import 'package:voicerra/widgets/recording/calm/recording_line.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';
import 'package:voicerra/widgets/recording/text/recording_text.dart';

class CalmRecording extends StatelessWidget {
  final RecordingController controller;
  final RecordingActions actions;

  const CalmRecording({
    super.key,
    required this.controller,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final recording = controller.recording;

    return PageFrame(
      title: recording.title,
      button: ShareButton(onTap: actions.onShare),
      dock: AudioDock(
        player: controller.player,
        marks: recording.marks,
        last: PlayerButton(
          tooltip: 'Trim',
          alignment: Alignment.centerRight,
          onTap: actions.onTrim,
          child: const Icon(Iconsax.scissor_1_copy, size: 24),
        ),
      ),
      sliver: RecordingText(
        controller: controller,
        onWriteText: actions.onWriteText,
      ),
      children: [
        RecordingLine(
          recording: recording,
          actions: actions,
          hasText: controller.pieces.isNotEmpty,
        ),
      ],
    );
  }
}
