import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/format.dart';

const String loadedPartQuestion = 'Delete what is already loaded ?';

class LoadedPart extends StatelessWidget {
  final int bytes;
  final VoidCallback onDelete;

  const LoadedPart({super.key, required this.bytes, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            '${formatFileSize(bytes)} is already here.',
            style: theme.textTheme.bodyMedium,
          ),
        ),
        TextButton(onPressed: onDelete, child: const Text('Delete it')),
      ],
    );
  }
}
