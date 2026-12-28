import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/utils/share_file.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class RecordingMenu extends StatelessWidget {
  final File recording;
  final PlayerController player;
  final VoidCallback onChanged;

  const RecordingMenu({
    super.key,
    required this.recording,
    required this.player,
    required this.onChanged,
  });

  Future<void> _share(BuildContext context) => shareFile(
    context,
    recording.path,
    title: p.basenameWithoutExtension(recording.path),
  );

  Future<void> _rename(BuildContext context) async {
    final title = await showTitleSheet(
      context,
      heading: 'Rename',
      label: 'New Name',
    );
    if (title == null || !context.mounted) return;
    final name = recordingTitle(title, DateTime.now());
    await attempt(context, () async {
      await player.stop();
      await const RecordingsService().rename(recording, name);
    }, onError: 'The recording could not be renamed.');
    onChanged();
  }

  Future<void> _delete(BuildContext context) async {
    if (!await confirmDelete(context) || !context.mounted) return;
    await attempt(context, () async {
      await player.stop();
      await recording.delete();
    }, onError: 'The recording could not be deleted.');
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final actions = {'Share': _share, 'Rename': _rename, 'Delete': _delete};

    return PopupMenuButton<String>(
      tooltip: 'More',
      onSelected: (name) => actions[name]!(context),
      itemBuilder: (context) => [
        for (final name in actions.keys)
          PopupMenuItem(value: name, child: Text(name)),
      ],
    );
  }
}
