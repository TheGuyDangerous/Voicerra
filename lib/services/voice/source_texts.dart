import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/services/texts/text_library.dart';

const int _latestTexts = 20;

Future<List<SourceText>> sourceTexts() async {
  final library = TextLibrary.instance;
  await library.load();
  final notes = NotesLibrary.instance;
  await notes.load();
  return [
    for (final text in library.texts.take(_latestTexts))
      SourceText(text.heading, await _wordsOf(library, text)),
    for (final note in notes.notes!)
      if (note.description.trim().isNotEmpty)
        SourceText(note.heading, note.description, isNote: true),
  ];
}

Future<String> _wordsOf(TextLibrary library, SavedText text) async {
  final pieces = await library.piecesOf(text);
  return pieces.map((piece) => piece.text).join(' ');
}
