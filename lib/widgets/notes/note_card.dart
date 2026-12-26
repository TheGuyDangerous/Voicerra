import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';

class NoteCard extends StatelessWidget {
  static const List<Color> _colors = [
    Color(0xffd2f2cd),
    Color(0xffcdd2f2),
    Color(0xffcdd2f2),
    Color(0xffa7ffeb),
  ];
  static const List<double> _heights = [100, 150, 150, 100];

  final Note note;
  final int index;
  final VoidCallback onTap;

  const NoteCard({
    super.key,
    required this.note,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: _colors[index % _colors.length],
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(
            minHeight: _heights[index % _heights.length],
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat.yMMMd().format(note.createdTime),
                style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                note.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
