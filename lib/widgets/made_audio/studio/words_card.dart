import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class WordsCard extends StatelessWidget {
  final MadeAudio audio;

  const WordsCard({super.key, required this.audio});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyLarge?.copyWith(height: 1.5);

    return StudioCard(
      onTap: () => showAppSheet<void>(
        context,
        AppSheet(
          title: audio.title,
          children: [SelectableText(audio.text, style: style)],
        ),
      ),
      child: Text(
        audio.text,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: style,
      ),
    );
  }
}
