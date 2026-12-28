import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/calm/entry_row.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/texts/progress_line.dart';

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
    final text = texts.library.textOf(recording);
    final row = EntryRow(
      title: recording.title,
      text: text?.opening ?? recordingTextLabel(texts, recording),
      detail: formatTime(recording.length),
      onTap: onTap,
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
