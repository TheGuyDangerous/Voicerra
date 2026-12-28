import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;

  const NoteCard({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat.yMMMd().format(note.createdTime),
            style: theme.textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(note.title, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}
