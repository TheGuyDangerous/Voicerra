import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/services/notes_database.dart';
import 'package:voicerra/services/speech/saved_transcript.dart';

Future<List<SourceText>> sourceTexts() async {
  final transcript = SavedTranscript();
  await transcript.load();
  final notes = await NotesDatabase.instance.readAllNotes();
  return [
    if (!transcript.isEmpty) SourceText('Your words', transcript.text),
    for (final note in notes.reversed)
      if (note.description.trim().isNotEmpty)
        SourceText(note.title, note.description),
  ];
}
