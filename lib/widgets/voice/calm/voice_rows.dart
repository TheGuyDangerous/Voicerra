import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class VoiceRows extends StatelessWidget {
  final VoiceActions actions;

  const VoiceRows({super.key, required this.actions});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CalmRow(
          icon: Iconsax.note_text_copy,
          title: 'Take a note or a transcript',
          onTap: actions.onTakeText,
        ),
        CalmRow(
          icon: Iconsax.arrow_swap_horizontal_copy,
          title: 'Change the voice of a recording',
          subtitle: 'The words stay, the speaker changes',
          onTap: actions.onSwap,
        ),
        CalmRow(
          icon: Iconsax.microphone_2_copy,
          title: 'Make a voice of your own',
          subtitle: 'Read a short text aloud',
          onTap: actions.onOwnVoice,
        ),
      ],
    );
  }
}
