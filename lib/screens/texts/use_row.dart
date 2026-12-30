import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/delete_text.dart';
import 'package:voicerra/screens/texts/move_text.dart';
import 'package:voicerra/screens/texts/save_as_note.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';
import 'package:voicerra/widgets/texts/row_sheet.dart';

RowActions rowActions(BuildContext context, LiveTranslation live) {
  final library = live.library;

  Future<void> use(
    SavedText text,
    Future<void> Function(String words) action,
  ) => attempt(context, () async {
    final words = plainText(await library.piecesOf(text));
    if (context.mounted) await action(words);
  }, onError: 'The text could not be opened.');

  late final RowActions actions;
  return actions = RowActions(
    onOpen: (text) => openText(context, text, live),
    onMore: (text) =>
        showAppSheet<void>(context, RowSheet(text: text, actions: actions)),
    onRead: (text) =>
        use(text, (words) => openVoice(context, text.heading, words)),
    onShare: (text) =>
        use(text, (words) => shareText(context, words, title: text.heading)),
    onSaveAsNote: (text) =>
        use(text, (words) => saveAsNote(context, text, words)),
    onDelete: (text) => deleteText(context, text, library),
    onMove: (text, place) => moveText(context, text, place, library),
  );
}
