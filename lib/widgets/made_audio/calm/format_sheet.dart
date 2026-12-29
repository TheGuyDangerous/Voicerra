import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/made_audio/audio_actions.dart';
import 'package:voicerra/widgets/made_audio/calm/format_row.dart';

class FormatSheet extends StatefulWidget {
  final MadeAudio audio;
  final AudioFormat format;
  final AudioActions actions;

  const FormatSheet({
    super.key,
    required this.audio,
    required this.format,
    required this.actions,
  });

  @override
  State<FormatSheet> createState() => _FormatSheetState();
}

class _FormatSheetState extends State<FormatSheet> {
  late AudioFormat _format = widget.format;

  void _choose(AudioFormat format) {
    widget.actions.onFormat(format);
    setState(() => _format = format);
  }

  void _save() {
    Navigator.pop(context);
    widget.actions.onSave();
  }

  @override
  Widget build(BuildContext context) {
    return AppSheet(
      title: 'Save it as',
      subtitle: 'The file says that a machine made the voice.',
      children: [
        for (final format in AudioFormat.values)
          FormatRow(
            format: format,
            size: formatFileSize(widget.audio.sizeAs(format)),
            isPicked: format == _format,
            onTap: () => _choose(format),
          ),
        const SizedBox(height: 16),
        ButtonBox(
          child: FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Iconsax.document_download_copy, size: 22),
            label: const Text('Save to this device'),
          ),
        ),
      ],
    );
  }
}
