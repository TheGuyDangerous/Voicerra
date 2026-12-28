import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/calm/word_action.dart';
import 'package:voicerra/widgets/common/calm/word_actions.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';

class RecorderDock extends StatelessWidget {
  final bool isPaused;
  final RecorderActions actions;

  const RecorderDock({
    super.key,
    required this.isPaused,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return WordActions(
      actions: [
        WordAction(
          icon: Iconsax.trash_copy,
          label: 'Discard',
          onTap: actions.onDiscard,
        ),
        WordAction(
          icon: isPaused ? Iconsax.play_copy : Iconsax.pause_copy,
          label: isPaused ? 'Continue' : 'Pause',
          onTap: actions.onPause,
        ),
        WordAction(
          icon: Iconsax.flag_copy,
          label: 'Mark',
          onTap: actions.onMark,
        ),
      ],
    );
  }
}
