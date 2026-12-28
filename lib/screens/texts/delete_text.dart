import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/utils/messages.dart';

Future<void> deleteText(
  BuildContext context,
  SavedText text,
  List<SpeechPiece> pieces,
  TextLibrary library,
) async {
  await attempt(context, () async {
    await library.delete(text);
    if (!context.mounted) return;
    showDeleted(
      context,
      'The text is deleted.',
      onUndo: () => library.save(text, pieces).ignore(),
    );
    Navigator.pop(context);
  }, onError: 'The text could not be deleted.');
}
