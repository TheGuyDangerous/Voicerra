import 'dart:io';

import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/common/section_title.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';

Future<File?> chooseAudioFile(
  BuildContext context,
  Future<File?> Function() pickAudio,
) async {
  final recordings = await const RecordingsService().list();
  if (!context.mounted) return null;
  final sheet = AudioFileSheet(recordings: recordings, pickAudio: pickAudio);
  final file = await showAppSheet<File>(context, sheet);
  if (file == null || !context.mounted) return null;
  final texts = RecordingTexts.instance;
  final recording = texts.library.at(file);
  if (recording == null) return file;
  await openRecording(context, recording, texts: texts, writesText: true);
  return null;
}

class AudioFileSheet extends StatelessWidget {
  final List<File> recordings;
  final Future<File?> Function() pickAudio;

  const AudioFileSheet({
    super.key,
    required this.recordings,
    required this.pickAudio,
  });

  Future<void> _pick(BuildContext context) async {
    await attempt(context, () async {
      final file = await pickAudio();
      if (context.mounted) Navigator.pop(context, file);
    }, onError: 'The file could not be opened.');
  }

  @override
  Widget build(BuildContext context) {
    final gap = LookScope.of(context).look.gap;

    return AppSheet(
      title: 'Open an audio file',
      subtitle: 'Its text is written on this device.',
      children: [
        ItemRow(
          icon: Iconsax.folder_open_copy,
          title: 'From this device',
          subtitle: 'MP3, M4A, WAV and others',
          isOnSheet: true,
          onTap: () => _pick(context),
        ),
        if (recordings.isNotEmpty) const SectionTitle(text: 'Your recordings'),
        for (final recording in recordings)
          Padding(
            padding: EdgeInsets.only(bottom: gap),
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
