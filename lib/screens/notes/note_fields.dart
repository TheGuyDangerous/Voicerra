import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';

class NoteFields {
  final TextEditingController title;
  final TextEditingController words;
  String _before = '';

  NoteFields(Note note, {required VoidCallback onChanged})
    : title = TextEditingController(text: note.title)..addListener(onChanged),
      words = TextEditingController(text: note.description)
        ..addListener(onChanged);

  Note writeInto(Note note) =>
      note.copy(title: title.text.trim(), description: words.text.trim());

  void startSpeech() {
    final text = words.text.trimRight();
    _before = text.isEmpty ? '' : '$text\n';
  }

  void showSpeech(String spoken) {
    if (spoken.isNotEmpty) words.text = '$_before$spoken';
  }

  void dispose() {
    title.dispose();
    words.dispose();
  }
}
