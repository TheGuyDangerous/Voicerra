import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/screens/recorder/open_recording_text.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recording_editor.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/utils/share_file.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class RecordingMenu extends StatelessWidget {
  final Recording recording;
  final RecordingTexts texts;
  final PlayerController player;

  const RecordingMenu({
    super.key,
    required this.recording,
    required this.texts,
    required this.player,
  });

  Future<void> _openText(BuildContext context) =>
      openRecordingText(context, texts, recording);

  Future<void> _share(BuildContext context) =>
      shareFile(context, recording.file.path, title: recording.title);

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
      await RecordingEditor(texts).rename(recording, name);
    }, onError: 'The recording could not be renamed.');
  }

  Future<void> _delete(BuildContext context) async {
    if (!await confirmDelete(context) || !context.mounted) return;
    await attempt(context, () async {
      await player.stop();
      await RecordingEditor(texts).delete(recording);
    }, onError: 'The recording could not be deleted.');
  }

  @override
  Widget build(BuildContext context) {
    final actions = {
      'Text': _openText,
      'Share': _share,
      'Rename': _rename,
      'Delete': _delete,
    };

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
