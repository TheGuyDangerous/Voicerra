import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/transcribe/audio_source_card.dart';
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          AudioSourceCard(
            icon: Iconsax.folder_copy,
            title: 'Pick an audio file',
            onTap: onPickFile,
          ),
          AudioSourceCard(
            icon: Iconsax.microphone_copy,
            title: 'Pick a recording',
            onTap: () => _pickRecording(context),
          ),
        ],
      ),
    );
  }
}
