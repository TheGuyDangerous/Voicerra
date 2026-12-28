import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/widgets/common/button_box.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/texts/progress_line.dart';

class JobProgress extends StatelessWidget {
  final FileTranscriber job;

  const JobProgress({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = job.progress;

    if (progress == null) {
      if (job.message.isEmpty) return const SizedBox.shrink();
      return Text(job.message, style: theme.textTheme.bodyMedium);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(text: job.step, detail: job.percent),
        const SizedBox(height: 8),
        ProgressLine(progress: progress),
        const SizedBox(height: 16),
        ButtonBox(
          child: OutlinedButton(onPressed: job.stop, child: const Text('Stop')),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
