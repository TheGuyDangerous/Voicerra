import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/common/studio/choice_switch.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class ExportCard extends StatelessWidget {
  final AudioFormat format;
  final int bytes;
  final ValueChanged<AudioFormat> onFormat;
  final VoidCallback onSave;

  const ExportCard({
    super.key,
    required this.format,
    required this.bytes,
    required this.onFormat,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Save as', style: theme.textTheme.titleMedium),
              ),
              Text(formatFileSize(bytes), style: theme.textTheme.titleSmall),
            ],
          ),
          ChoiceSwitch(
            choices: [for (final format in AudioFormat.values) format.label],
            selected: format.label,
            onSelected: (label) => onFormat(
              AudioFormat.values.firstWhere((format) => format.label == label),
            ),
          ),
          ButtonBox(
            child: FilledButton.icon(
              onPressed: onSave,
              icon: const Icon(Iconsax.document_download_copy, size: 22),
              label: const Text('Save to this device'),
            ),
          ),
          Text(
            'The file says that a machine made the voice.',
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall,
          ),
        ],
      ),
    );
  }
}
