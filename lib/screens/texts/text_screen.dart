import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/texts/text_screen_state.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<void> openText(
  BuildContext context,
  SavedText text,
  LiveTranslation live, {
  FileTranscriber? job,
}) {
  return openEntry<void>(
    context,
    entry: text.id,
    builder: (_) => TextScreen(text: text, live: live, job: job),
  );
}

class TextScreen extends StatefulWidget {
  final SavedText text;
  final LiveTranslation live;
  final FileTranscriber? job;

  const TextScreen({
    super.key,
    required this.text,
    required this.live,
    this.job,
  });

  @override
  State<TextScreen> createState() => TextScreenState();
}
