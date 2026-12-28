import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_writer.dart';

class NoteWriter extends TextWriter {
  NoteWriter() : super(TextLibrary.instance);

  @override
  bool get keepsText => false;

  @override
  Future<void> save({int from = 0}) async {}
}
