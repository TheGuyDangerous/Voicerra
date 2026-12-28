import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/common/studio/word_card.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';

class RecorderDesk extends StatelessWidget {
  final bool isPaused;
  final RecorderActions actions;

  const RecorderDesk({
    super.key,
    required this.isPaused,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        WordCard(
          icon: isPaused ? Iconsax.play_copy : Iconsax.pause_copy,
          label: isPaused ? 'Continue' : 'Pause',
          onTap: actions.onPause,
        ),
        TwinRow(
          left: WordCard(
            icon: Iconsax.trash_copy,
            label: 'Discard',
            onTap: actions.onDiscard,
          ),
          right: WordCard(
            icon: Iconsax.flag_copy,
            label: 'Mark',
            onTap: actions.onMark,
          ),
        ),
      ],
    );
  }
}
