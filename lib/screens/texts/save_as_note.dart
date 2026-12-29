import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/first_words.dart';
import 'package:voicerra/utils/messages.dart';

Future<void> saveAsNote(
  BuildContext context,
  SavedText text,
  String words,
) async {
  final isSpoken = text.title.isEmpty;
  await attempt(context, () async {
    await NotesLibrary.instance.save(
      Note.now(
        title: isSpoken ? firstWords(words) : text.title,
        description: words,
        source: isSpoken ? NoteSource.spoken : NoteSource.recording,
      ),
    );
    if (context.mounted) showMessage(context, 'The text is saved in Notes.');
  }, onError: 'The note could not be saved.');
}
