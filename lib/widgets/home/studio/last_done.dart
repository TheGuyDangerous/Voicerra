import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/studio/twin_row.dart';
import 'package:voicerra/widgets/home/home_actions.dart';
import 'package:voicerra/widgets/home/home_texts.dart';
import 'package:voicerra/widgets/home/studio/last_text_card.dart';
import 'package:voicerra/widgets/texts/job_row.dart';
import 'package:voicerra/widgets/texts/text_tile.dart';

class LastDone extends StatelessWidget {
  final HomeTexts texts;
  final HomeActions actions;

  const LastDone({super.key, required this.texts, required this.actions});

  @override
  Widget build(BuildContext context) {
    final job = texts.job;
    final layout = WindowLayout.of(context);
    final shown = layout.choose(phone: 3, medium: 5, wide: 5);
    final hasMore = texts.hasMore(shown);
    final first = texts.first(shown);
    final hasPair = layout == WindowLayout.phone && first.length == 3;
    if (texts.isEmpty) return const SizedBox.shrink();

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
        if (texts.canSearch)
          SearchField(hint: 'Search in your texts', onTap: actions.onSearch),
        if (job != null) JobRow(job: job, onTap: () => actions.onJob(job)),
        for (final text in first.take(hasPair ? 1 : first.length))
          TextTile(text: text, actions: actions.row),
        if (hasPair)
          TwinRow(
            left: LastTextCard(text: first[1], actions: actions.row),
            right: LastTextCard(text: first[2], actions: actions.row),
          ),
      ],
    );
  }
}
