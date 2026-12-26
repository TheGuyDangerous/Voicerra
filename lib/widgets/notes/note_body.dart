import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/theme/app_colors.dart';

class NoteBody extends StatelessWidget {
  final Note note;

  const NoteBody({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 40),
      children: [
        Text(
          note.title,
          style: theme.textTheme.titleLarge?.copyWith(
            color: mutedText,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 25),
        Text(
          DateFormat.yMMMd().format(note.createdTime),
          style: theme.textTheme.titleSmall,
        ),
        const SizedBox(height: 28),
        SelectableText(
          note.description,
          style: theme.textTheme.bodyLarge?.copyWith(fontSize: 20),
        ),
      ],
    );
  }
}
