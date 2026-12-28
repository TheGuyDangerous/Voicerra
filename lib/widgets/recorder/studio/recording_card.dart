import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/recording_text_label.dart';
import 'package:voicerra/widgets/common/split/chosen_row.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';
import 'package:voicerra/widgets/recorder/studio/small_wave.dart';

class RecordingCard extends StatelessWidget {
  final Recording recording;
  final RecordingTexts texts;
  final VoidCallback onTap;

  const RecordingCard({
    super.key,
    required this.recording,
    required this.texts,
    required this.onTap,
  });

  String get _subtitle {
    final length = formatTime(recording.length);
    final text = texts.library.textOf(recording);
    if (texts.isWriting(recording)) return recordingTextLabel(texts, recording);
    if (text == null) return '$length, ${recordingTextLabel(texts, recording)}';
    if (text.language.isEmpty) return length;
    return '$length, ${languageOf(text.language).name}';
  }

  @override
  Widget build(BuildContext context) {
    final isWriting = texts.isWriting(recording);
    final code = isWriting
        ? texts.job!.writer.transcript.language
        : texts.library.textOf(recording)?.language;

    return ChosenRow(
      entry: recording.name,
      child: LineCard(
        leading: LanguageDisc(language: languageOf(code ?? '')),
        title: recording.title,
        subtitle: _subtitle,
        trailing: SmallWave(
          key: ValueKey('${recording.name} ${recording.bytes}'),
          path: recording.file.path,
          progress: isWriting ? texts.job!.progress ?? 1 : 1,
        ),
        onTap: onTap,
      ),
    );
  }
}
