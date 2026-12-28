import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/desk_card.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class VoiceWays extends StatelessWidget {
  final VoiceActions actions;

  const VoiceWays({super.key, required this.actions});

  @override
  Widget build(BuildContext context) {
    return TwinRow(
      left: DeskCard(
        leading: const IconDisc(icon: Iconsax.user_add_copy),
        title: 'Add your voice',
        subtitle: 'Read one text aloud',
        onTap: actions.onOwnVoice,
      ),
      right: DeskCard(
        leading: const IconDisc(icon: Iconsax.arrow_swap_horizontal_copy),
        title: 'Swap a voice',
        subtitle: 'In any recording',
        onTap: actions.onSwap,
      ),
    );
  }
}
