import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/calm/entry_row.dart';
import 'package:voicerra/widgets/common/progress_line.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/recorder/recording_texture.dart';

class RecordingRow extends StatelessWidget {
  final Recording recording;
  final RecordingTexts texts;
  final VoidCallback onTap;

  const RecordingRow({
    super.key,
    required this.recording,
    required this.texts,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isWritten = texts.library.stepOf(recording) == RecordingStep.written;
    final row = Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: RecordingTexture(
              key: ValueKey('${recording.name} ${recording.bytes}'),
              recording: recording,
            ),
          ),
        ),
        EntryRow(
          title: recording.title,
          text: isWritten
              ? texts.library.textOf(recording)!.opening
              : recordingTextLabel(texts, recording),
          detail: formatTime(recording.length),
          onTap: onTap,
        ),
      ],
    );

    return ChosenRow(
      entry: recording.name,
      child: Column(
        children: [
          row,
          if (texts.isWriting(recording))
            ProgressLine(progress: texts.job!.progress ?? 1),
          if (texts.isWriting(recording)) const SizedBox(height: 10),
        ],
      ),
    );
  }
}
