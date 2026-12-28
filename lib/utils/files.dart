import 'dart:io';

import 'package:file_picker/file_picker.dart';

Future<File?> pickAudioFromStorage() async {
  final picked = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: ['wav'],
  );
  final path = picked?.path;
  return path == null ? null : File(path);
}
