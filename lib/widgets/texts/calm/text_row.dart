import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/calm/entry_row.dart';

class TextRow extends StatelessWidget {
  final SavedText text;
  final VoidCallback onTap;

  const TextRow({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return EntryRow(
      title: text.heading,
      text: text.rest.isEmpty ? formatLength(text.length) : text.rest,
      detail: formatWhen(text.createdTime, DateTime.now()),
      onTap: onTap,
    );
  }
}
