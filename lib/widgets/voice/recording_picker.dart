import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';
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
          Padding(
            padding: EdgeInsets.only(bottom: LookScope.of(context).look.gap),
            child: ItemRow(
              icon: Iconsax.microphone_copy,
              title: p.basenameWithoutExtension(recording.path),
              subtitle: formatFileSize(recording.lengthSync()),
              isOnSheet: true,
              onTap: () => Navigator.pop(context, recording),
            ),
          ),
      ],
    );
  }
}
