import 'package:flutter/foundation.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/texts/file_transcriber.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/screens/translation/text_translation.dart';

class RecordingWords with ChangeNotifier {
  final RecordingTexts texts;
  final LiveTranslation live;
  FileTranscriber? job;
  SavedText? text;
  TextTranslation? translation;
  List<SpeechPiece> pieces = [];
  SavedText? _opened;
  bool _isOpened = false;
  int _turn = 0;
  bool _isDisposed = false;

  RecordingWords(this.texts, this.live);

  void follow(Recording recording) {
    job = texts.isWriting(recording) ? texts.job : null;
    if (job != null) return _showWriting(job!);
    final saved = texts.library.textOf(recording);
    final isRenamed = _isOnlyRenamed(saved);
    text = saved;
    if (isRenamed) _opened = saved;
    if (!_isOpened || saved != _opened) _open(saved).ignore();
  }

  bool _isOnlyRenamed(SavedText? saved) =>
      saved != null &&
      saved.title != text?.title &&
      saved.opening == text?.opening &&
      saved.length == text?.length;

  void _showWriting(FileTranscriber job) {
    _isOpened = false;
    _turn++;
    _use(null);
    text = job.writer.text;
    pieces = job.writer.transcript.allPieces;
  }

  Future<void> _open(SavedText? saved) async {
    final turn = ++_turn;
    _isOpened = true;
    _opened = saved;
    final next = saved == null ? null : await live.open(saved);
    if (_isDisposed || turn != _turn) return next?.dispose();
    _use(next);
    _showPieces();
  }

  void _use(TextTranslation? next) {
    translation?.dispose();
    translation = next?..addListener(_showPieces);
  }

  void _showPieces() {
    pieces = translation?.pieces ?? [];
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _use(null);
    super.dispose();
  }
}
