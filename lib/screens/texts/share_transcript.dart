import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/text_format.dart';
import 'package:voicerra/utils/file_name.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/utils/share_file.dart';
import 'package:voicerra/utils/share_text.dart';
import 'package:voicerra/utils/subtitles.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/texts/share_sheet.dart';

Future<void> chooseTextFormat(
  BuildContext context,
  List<SpeechPiece> pieces, {
  required String title,
}) async {
  if (pieces.isEmpty) return showMessage(context, 'There is no text yet.');
  await showAppSheet<void>(
    context,
    ShareSheet(
      onText: (format) => shareTranscript(context, pieces, format, title),
    ),
  );
}

Future<void> shareTranscript(
  BuildContext context,
  List<SpeechPiece> pieces,
  TextFormat format,
  String title,
) => attempt(context, () async {
  if (format == TextFormat.plain) {
    return shareText(context, plainText(pieces), title: title);
  }
  final temporary = await getTemporaryDirectory();
  final folder = Directory(p.join(temporary.path, 'export'));
  await folder.create(recursive: true);
  final name = '${safeFileName(title)}.${format.ending}';
  final file = File(p.join(folder.path, name));
  await file.writeAsString(subtitles(pieces, format));
  if (!context.mounted) return;
  await shareFile(context, file.path, title: title, mimeType: format.mimeType);
}, onError: 'The text could not be shared.');
