import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/texts/text_screen_state.dart';
import 'package:voicerra/services/texts/text_library.dart';

Future<void> openText(
  BuildContext context,
  SavedText text, {
  required TextLibrary library,
  FileTranscriber? job,
}) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => TextScreen(text: text, library: library, job: job),
    ),
  );
}

class TextScreen extends StatefulWidget {
  final SavedText text;
  final TextLibrary library;
  final FileTranscriber? job;

  const TextScreen({
    super.key,
    required this.text,
    required this.library,
    this.job,
  });

  @override
  State<TextScreen> createState() => TextScreenState();
}
