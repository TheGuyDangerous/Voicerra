import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/transcribe/recording_picker.dart';
import 'package:voicerra/widgets/transcribe/transcribe_progress.dart';

class TranscribeActions extends StatelessWidget {
  final double? progress;
  final VoidCallback onStop;
  final VoidCallback onPickFile;
  final ValueChanged<File> onRecordingPicked;

  const TranscribeActions({
    super.key,
    required this.progress,
    required this.onStop,
    required this.onPickFile,
    required this.onRecordingPicked,
  });

  Future<void> _pickRecording(BuildContext context) async {
    final recording = await showRecordingPicker(context);
    if (recording != null) onRecordingPicked(recording);
  }

  @override
  Widget build(BuildContext context) {
    final progress = this.progress;

    if (progress != null) {
      return TranscribeProgress(progress: progress, onStop: onStop);
    }
    return Column(
      spacing: LookScope.of(context).look.gap,
      children: [
        ItemRow(
          icon: Iconsax.folder_copy,
          title: 'Pick an audio file',
          subtitle: 'From this phone',
          onTap: onPickFile,
        ),
        ItemRow(
          icon: Iconsax.microphone_copy,
          title: 'Pick a recording',
          subtitle: 'From the Recorder',
          onTap: () => _pickRecording(context),
        ),
      ],
    );
  }
}
