import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:voicerra/services/speech/sound_file.dart';

Future<File?> pickAudioFromStorage() async {
  final picked = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: SoundFile.extensions,
  );
  final path = picked?.path;
  return path == null ? null : File(path);
}

void forgetPickedFiles() => FilePicker.clearTemporaryFiles().ignore();
