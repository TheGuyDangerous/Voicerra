import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/utils/note_detail.dart';
import 'package:voicerra/widgets/common/studio/stage_card.dart';
import 'package:voicerra/widgets/common/studio/stage_text.dart';
import 'package:voicerra/widgets/notes/note_star.dart';

class NoteStage extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  const NoteStage({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onPrimaryContainer;

    return StageCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Row(
            children: [
              Expanded(child: StageText(title: note.heading)),
              if (note.isImportant) NoteStar(color: color),
            ],
          ),
          if (note.rest.isNotEmpty)
            Text(
              note.rest,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: color,
                height: 1.4,
              ),
            ),
          Text(
            studioNoteDetail(note),
            style: theme.textTheme.titleSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
