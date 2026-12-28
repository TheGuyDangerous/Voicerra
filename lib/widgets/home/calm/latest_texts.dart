import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/texts/calm/text_row.dart';
import 'package:voicerra/widgets/texts/job_row.dart';

class LatestTexts extends StatelessWidget {
  final List<SavedText> texts;
  final FileTranscriber? job;
  final HomeActions actions;

  const LatestTexts({
    super.key,
    required this.texts,
    required this.job,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final job = this.job;
    final shown = WindowLayout.of(context).choose(phone: 3, medium: 5, wide: 8);
    final hasMore = texts.length > shown;
    if (texts.isEmpty && job == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          text: 'Latest',
          detail: hasMore ? 'See all' : null,
          onDetail: hasMore ? actions.onAllTexts : null,
          isBesidePage: WindowLayout.of(context) == WindowLayout.wide,
        ),
        if (job != null) JobRow(job: job, onTap: () => actions.onJob(job)),
        for (final text in texts.take(shown))
          TextRow(text: text, onTap: () => actions.onText(text)),
      ],
    );
  }
}
