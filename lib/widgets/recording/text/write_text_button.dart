import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/widgets/common/button_box.dart';

class WriteTextButton extends StatelessWidget {
  final RecordingStep step;
  final VoidCallback onTap;

  const WriteTextButton({super.key, required this.step, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: ButtonBox(
        child: FilledButton.icon(
          onPressed: onTap,
          icon: const Icon(Iconsax.document_text_copy, size: 22),
          label: Text(
            step == RecordingStep.open ? 'Write the text' : 'Try again',
          ),
        ),
      ),
    );
  }
}
