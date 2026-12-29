import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/widgets/common/button_box.dart';

class WriteTextButton extends StatelessWidget {
  final RecordingStep step;
  final bool hasPart;
  final VoidCallback onTap;

  const WriteTextButton({
    super.key,
    required this.step,
    required this.hasPart,
    required this.onTap,
  });

  String get _label {
    if (step != RecordingStep.open) return 'Try again';
    return hasPart ? 'Write the whole text' : 'Write the text';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: ButtonBox(
        child: FilledButton.icon(
          onPressed: onTap,
          icon: const Icon(Iconsax.document_text_copy, size: 22),
          label: Text(_label),
        ),
      ),
    );
  }
}
