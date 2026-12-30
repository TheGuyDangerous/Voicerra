import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/texts/delete_text.dart';
import 'package:voicerra/screens/texts/move_text.dart';
import 'package:voicerra/screens/texts/save_as_note.dart';
import 'package:voicerra/screens/texts/share_transcript.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/texts/row_actions.dart';
import 'package:voicerra/widgets/texts/row_sheet.dart';

RowActions rowActions(BuildContext context, LiveTranslation live) {
  final library = live.library;

  Future<void> use(
    SavedText text,
    Future<void> Function(List<SpeechPiece> pieces) action,
  ) => attempt(context, () async {
    final pieces = await library.piecesOf(text);
    if (context.mounted) await action(pieces);
  }, onError: 'The text could not be opened.');

  late final RowActions actions;
  return actions = RowActions(
    onOpen: (text) => openText(context, text, live),
    onMore: (text) =>
        showAppSheet<void>(context, RowSheet(text: text, actions: actions)),
    onRead: (text) => use(
      text,
      (pieces) => openVoice(context, text.heading, plainText(pieces)),
    ),
    onShare: (text) => use(
      text,
      (pieces) => chooseTextFormat(context, pieces, title: text.heading),
    ),
    onSaveAsNote: (text) =>
        use(text, (pieces) => saveAsNote(context, text, plainText(pieces))),
    onDelete: (text) => deleteText(context, text, library),
    onMove: (text, place) => moveText(context, text, place, library),
  );
}
