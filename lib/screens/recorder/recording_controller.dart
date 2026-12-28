import 'package:flutter/foundation.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/recorder/recording_editor.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/services/recordings/recording_library.dart';

class RecordingController with ChangeNotifier {
  final RecordingTexts texts;
  Recording recording;
  late AudioPlayerController player = AudioPlayerController(recording.length);
  List<SpeechPiece> pieces = [];
  SavedText? text;
  bool _isDisposed = false;

  RecordingController(this.texts, this.recording) {
    library.addListener(_refresh);
    texts.addListener(_refresh);
    _refresh();
  }

  RecordingLibrary get library => texts.library;
  FileTranscriber? get job => texts.isWriting(recording) ? texts.job : null;
  RecordingStep get step => library.stepOf(recording);

  Future<void> open() => player.load(recording.file.path);

  Future<void> rename(String title) =>
      _change((editor) => editor.rename(recording, title));

  Future<void> trim(Duration start, Duration end) =>
      _change((editor) => editor.trim(recording, start, end));

  Future<void> delete() async {
    await player.pause();
    await RecordingEditor(texts).delete(recording);
  }

  Future<void> _change(
    Future<Recording> Function(RecordingEditor editor) change,
  ) async {
    final old = player;
    await old.pause();
    final next = await change(RecordingEditor(texts));
    if (_isDisposed) return;
    recording = next;
    player = AudioPlayerController(next.length);
    notifyListeners();
    old.dispose();
  }

  void _refresh() {
    recording = library.at(recording.file) ?? recording;
    final job = this.job;
    if (job != null) {
      pieces = job.writer.transcript.allPieces;
      text = job.writer.text;
    } else if (library.textOf(recording) != text) {
      _loadPieces().ignore();
    }
    notifyListeners();
  }

  Future<void> _loadPieces() async {
    final wanted = text = library.textOf(recording);
    final next = wanted == null
        ? <SpeechPiece>[]
        : await library.texts.piecesOf(wanted);
    if (_isDisposed || wanted != text) return;
    pieces = next;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    library.removeListener(_refresh);
    texts.removeListener(_refresh);
    player.dispose();
    super.dispose();
  }
}
