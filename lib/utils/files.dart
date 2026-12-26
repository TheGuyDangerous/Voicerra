import 'package:file_picker/file_picker.dart';

Future<List<int>?> pickKeyFromStorage() => _pickFile('json');

Future<List<int>?> pickAudioFromStorage() => _pickFile('wav');

Future<List<int>?> _pickFile(String extension) async {
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: [extension],
  );
  return file?.readAsBytes();
}
