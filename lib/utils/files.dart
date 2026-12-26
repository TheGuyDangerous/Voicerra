import 'dart:io';

import 'package:file_picker/file_picker.dart';

Future<List<int>?> pickKeyFromStorage() async {
  return (await _pickFile('json'))?.readAsBytes();
}

Future<File?> pickAudioFromStorage() async {
  final path = (await _pickFile('wav'))?.path;
  return path == null ? null : File(path);
}

Future<PlatformFile?> _pickFile(String extension) {
  return FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: [extension],
  );
}
