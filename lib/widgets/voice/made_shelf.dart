import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/split/aside_page.dart';
import 'package:voicerra/widgets/voice/made_row.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';

class MadeShelf extends StatelessWidget {
  final List<MadeAudio> made;
  final VoiceActions actions;

  const MadeShelf({super.key, required this.made, required this.actions});

  @override
  Widget build(BuildContext context) {
    if (made.isEmpty) return const SizedBox.shrink();
    final count = WindowLayout.of(context).choose(phone: 3, medium: 4, wide: 8);
    final hasMore = made.length > count;

    return Column(
      spacing: LookScope.of(context).look.gap,
      children: [
        SectionTitle(
          text: 'Made audio',
          detail: hasMore ? 'See all' : null,
          onDetail: hasMore ? actions.onAllMade : null,
          isBesidePage: AsidePage.hasAside(context),
        ),
        for (final audio in made.take(count))
          MadeRow(audio: audio, onTap: () => actions.onOpen(audio)),
      ],
    );
  }
}
