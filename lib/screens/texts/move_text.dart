import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/utils/messages.dart';

Future<void> moveText(
  BuildContext context,
  SavedText text,
  TextPlace place,
  TextLibrary library,
) async {
  await attempt(context, () async {
    await library.move(text, place);
    if (!context.mounted || place != TextPlace.archived) return;
    showDeleted(
      context,
      'The text is in the archive.',
      onUndo: () => library.move(text, text.place).ignore(),
    );
  }, onError: 'The text could not be moved.');
}
