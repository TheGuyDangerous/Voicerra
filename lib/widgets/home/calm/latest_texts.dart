import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/home_texts.dart';
import 'package:voicerra/widgets/texts/job_row.dart';
import 'package:voicerra/widgets/texts/text_tile.dart';

class LatestTexts extends StatelessWidget {
  final HomeTexts texts;
  final HomeActions actions;

  const LatestTexts({super.key, required this.texts, required this.actions});

  @override
  Widget build(BuildContext context) {
    final job = texts.job;
    final shown = WindowLayout.of(context).choose(phone: 3, medium: 5, wide: 8);
    final hasMore = texts.hasMore(shown);
    if (texts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          text: 'Latest',
          detail: hasMore ? 'See all' : null,
          onDetail: hasMore ? actions.onAllTexts : null,
          isBesidePage: WindowLayout.of(context) == WindowLayout.wide,
        ),
        if (texts.canSearch)
          SearchField(hint: 'Search in your texts', onTap: actions.onSearch),
        if (job != null) JobRow(job: job, onTap: () => actions.onJob(job)),
        for (final text in texts.first(shown))
          TextTile(text: text, actions: actions.row),
      ],
    );
  }
}
