import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/format.dart';

Future<File?> showRecordingPicker(BuildContext context) async {
  final recordings = await const RecordingsService().list();
  if (!context.mounted) return null;
  return showModalBottomSheet<File>(
    context: context,
    showDragHandle: true,
    builder: (_) => RecordingPicker(recordings: recordings),
  );
}

class RecordingPicker extends StatelessWidget {
  final List<File> recordings;

  const RecordingPicker({super.key, required this.recordings});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (recordings.isEmpty) {
      return SizedBox(
        height: 160,
        width: double.infinity,
        child: Center(
          child: Text('No recordings', style: theme.textTheme.titleMedium),
        ),
      );
    }
    return SafeArea(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: recordings.length,
        itemBuilder: (context, index) {
          final recording = recordings[index];
          return ListTile(
            title: Text(p.basenameWithoutExtension(recording.path)),
            subtitle: Text(formatFileSize(recording.lengthSync())),
            onTap: () => Navigator.pop(context, recording),
          );
        },
      ),
    );
  }
}
