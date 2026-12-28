import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/utils/note_detail.dart';
import 'package:voicerra/widgets/notes/note_star.dart';

class NoteRow extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  const NoteRow({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Text(
                    note.heading,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.displaySmall,
                  ),
                ),
                if (note.isImportant)
                  NoteStar(color: theme.colorScheme.primary),
              ],
            ),
            if (note.rest.isNotEmpty)
              Text(
                note.rest,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge,
              ),
            Text(calmNoteDetail(note), style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
