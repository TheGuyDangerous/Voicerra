import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/services/voice/audio_export.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/share_file.dart';

const String _notMade = 'The file could not be made. Please try again.';

Future<void> shareAudio(
  BuildContext context,
  MadeAudio audio,
  AudioFormat format,
) => attempt(context, () async {
  final file = await const AudioExport().make(audio, format);
  if (!context.mounted) return;
  await shareFile(
    context,
    file.path,
    title: audio.title,
    mimeType: format.mimeType,
  );
}, onError: _notMade);

Future<void> saveAudio(
  BuildContext context,
  MadeAudio audio,
  AudioFormat format,
) => attempt(context, () async {
  final file = await const AudioExport().make(audio, format);
  final saved = await FilePicker.saveFile(
    fileName: const AudioExport().fileName(audio, format),
    bytes: await file.readAsBytes(),
    mimeType: format.mimeType,
  );
  if (saved != null && context.mounted) {
    showMessage(context, 'The file is saved.');
  }
}, onError: _notMade);
