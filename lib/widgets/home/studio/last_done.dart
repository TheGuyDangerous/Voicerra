import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/studio/last_text_card.dart';
import 'package:voicerra/widgets/texts/job_row.dart';
import 'package:voicerra/widgets/texts/studio/recent_card.dart';

class LastDone extends StatelessWidget {
  final List<SavedText> texts;
  final FileTranscriber? job;
  final HomeActions actions;

  const LastDone({
    super.key,
    required this.texts,
    required this.job,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final job = this.job;
    final layout = WindowLayout.of(context);
    final shown = layout.choose(phone: 3, medium: 5, wide: 5);
    final hasMore = texts.length > shown;
    final hasPair = layout == WindowLayout.phone && texts.length >= 3;
    if (texts.isEmpty && job == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        SectionTitle(
          text: 'Last done',
          detail: hasMore ? 'See all' : null,
          onDetail: hasMore ? actions.onAllTexts : null,
          isBesidePage: layout == WindowLayout.wide,
        ),
        if (job != null) JobRow(job: job, onTap: () => actions.onJob(job)),
        for (final text in texts.take(hasPair ? 1 : shown))
          RecentCard(text: text, onTap: () => actions.onText(text)),
        if (hasPair)
          TwinRow(
            left: LastTextCard(text: texts[1], onText: actions.onText),
            right: LastTextCard(text: texts[2], onText: actions.onText),
          ),
      ],
    );
  }
}
