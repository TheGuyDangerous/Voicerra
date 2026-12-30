import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<void> deleteText(
  BuildContext context,
  SavedText text,
  TextLibrary library, {
  List<SpeechPiece>? written,
  VoidCallback? onDeleted,
}) async {
  await attempt(context, () async {
    final pieces = written ?? await library.piecesOf(text);
    final translations = await library.translations.rowsOf(text.id);
    await library.delete(text);
    if (!context.mounted) return;
    showDeleted(
      context,
      'The text is deleted.',
      onUndo: () => library
          .save(text, pieces)
          .then((_) => library.translations.putBack(translations))
          .ignore(),
    );
    if (ListRoute.of(context)?.chosen.value?.$2 == text.id) {
      closeEntries(context);
    }
    onDeleted?.call();
  }, onError: 'The text could not be deleted.');
}
