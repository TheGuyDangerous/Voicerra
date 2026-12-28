import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';

Future<File?> showRecordingPicker(BuildContext context) async {
  final recordings = await const RecordingsService().list();
  if (!context.mounted) return null;
  return showAppSheet<File>(context, RecordingPicker(recordings: recordings));
}

class RecordingPicker extends StatelessWidget {
  final List<File> recordings;

  const RecordingPicker({super.key, required this.recordings});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppSheet(
      title: 'Recordings',
      children: [
        if (recordings.isEmpty)
          Text('No recordings', style: theme.textTheme.titleMedium),
        for (final recording in recordings)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(p.basenameWithoutExtension(recording.path)),
            subtitle: Text(formatFileSize(recording.lengthSync())),
            onTap: () => Navigator.pop(context, recording),
          ),
      ],
    );
  }
}
