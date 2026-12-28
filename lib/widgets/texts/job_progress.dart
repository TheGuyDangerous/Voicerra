import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/widgets/common/work_progress.dart';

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
    return WorkProgress(
      title: job.step,
      detail: job.percent,
      progress: progress,
      button: 'Stop',
      onButton: job.stop,
    );
  }
}
