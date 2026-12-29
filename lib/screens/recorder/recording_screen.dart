import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/screens/recorder/recording_screen_state.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

Future<void> openRecording(
  BuildContext context,
  Recording recording, {
  required RecordingTexts texts,
  bool writesText = false,
}) {
  return openEntry(
    context,
    entry: recording.name,
    builder: (_) => RecordingScreen(
      recording: recording,
      texts: texts,
      writesText: writesText,
    ),
  );
}

class RecordingScreen extends StatefulWidget {
  final Recording recording;
  final RecordingTexts texts;
  final bool writesText;
  final ModelDownloads? downloads;
  final NotesLibrary? notes;
  final LiveTranslation? live;

  const RecordingScreen({
    super.key,
    required this.recording,
    required this.texts,
    this.writesText = false,
    this.downloads,
    this.notes,
    this.live,
  });

  @override
  State<RecordingScreen> createState() => RecordingScreenState();
}
