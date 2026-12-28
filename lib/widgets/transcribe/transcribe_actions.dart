import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';
import 'package:voicerra/widgets/transcribe/key_notice.dart';
import 'package:voicerra/widgets/transcribe/recording_picker.dart';

class TranscribeActions extends StatelessWidget {
  final bool hasKey;
  final bool isTranscribing;
  final VoidCallback onKeyChanged;
  final VoidCallback onPickFile;
  final ValueChanged<File> onRecordingPicked;

  const TranscribeActions({
    super.key,
    required this.hasKey,
    required this.isTranscribing,
    required this.onKeyChanged,
    required this.onPickFile,
    required this.onRecordingPicked,
  });

  Future<void> _pickRecording(BuildContext context) async {
    final recording = await showRecordingPicker(context);
    if (recording != null) onRecordingPicked(recording);
  }

  @override
  Widget build(BuildContext context) {
    if (isTranscribing) {
      return const Center(
        child: SizedBox.square(dimension: 90, child: ListeningWave()),
      );
    }
    if (!hasKey) return KeyNotice(onKeyChanged: onKeyChanged);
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
