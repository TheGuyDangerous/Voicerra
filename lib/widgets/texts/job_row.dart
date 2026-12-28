import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/progress_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class JobRow extends StatelessWidget {
  final FileTranscriber job;
  final VoidCallback onTap;

  const JobRow({super.key, required this.job, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          job.writer.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium,
        ),
        Text('${job.step}, ${job.percent}', style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        ProgressLine(progress: job.progress ?? 1),
      ],
    );

    return ByLook(
      calm: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: content,
        ),
      ),
      studio: StudioCard(onTap: onTap, child: content),
    );
  }
}
