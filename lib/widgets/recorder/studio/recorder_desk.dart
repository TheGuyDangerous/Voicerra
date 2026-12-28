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
      spacing: 12,
      children: [
        TwinRow(
          left: WordCard(
            icon: Iconsax.flag_copy,
            label: 'Mark',
            onTap: actions.onMark,
          ),
          right: WordCard(
            icon: isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
            label: isPaused ? 'Continue' : 'Pause',
            onTap: actions.onPause,
          ),
        ),
        TwinRow(
          left: WordCard(
            icon: Iconsax.trash_copy,
            label: 'Discard',
            onTap: actions.onDiscard,
          ),
          right: WordCard(
            icon: Icons.check_rounded,
            label: 'Save',
            onTap: actions.onSave,
          ),
        ),
      ],
    );
  }
}
