import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';
import 'package:voicerra/widgets/transcribe/audio_source_card.dart';
import 'package:voicerra/widgets/transcribe/key_notice.dart';
import 'package:voicerra/widgets/transcribe/recording_picker.dart';

class TranscribeActions extends StatelessWidget {
  final bool hasKey;
  final bool isTranscribing;
  final VoidCallback onKeyChanged;
  final VoidCallback onPickFile;
  final ValueChanged<List<int>> onRecordingPicked;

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
    if (recording != null) onRecordingPicked(await recording.readAsBytes());
  }

  @override
  Widget build(BuildContext context) {
    if (isTranscribing) {
      return const Center(
        child: SizedBox.square(dimension: 90, child: ListeningWave()),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          if (!hasKey) KeyNotice(onKeyChanged: onKeyChanged),
          if (hasKey) ...[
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
        ],
      ),
    );
  }
}
