import 'package:flutter/foundation.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/unfinished_speech.dart';
import 'package:voicerra/services/texts/text_writer.dart';

class ListeningTalk {
  static const String failed = 'Voicerra stopped listening. Please try again.';
  static const String unsaved = 'The text could not be saved.';

  final TextWriter writer;
  final Duration offset;
  final UnfinishedSpeech _unfinished;
  SpeechSession? session;
  bool _isOver = false;

  ListeningTalk(this.writer)
    : offset = writer.transcript.length,
      _unfinished = UnfinishedSpeech(
        textId: writer.id,
        offset: writer.transcript.length,
      );

  void hear(Uint8List audio) {
    if (writer.keepsText && !_isOver) _unfinished.hear(audio);
    session?.hear(audio);
  }

  Future<void> finish() async {
    _isOver = true;
    await writer.finish();
    _unfinished.drop().ignore();
  }

  SpeechSession follow(
    SpeechSession session, {
    required VoidCallback onChanged,
    required VoidCallback onError,
    required VoidCallback onDone,
  }) {
    session.updates.listen(
      (update) {
        if (_add(update)) onChanged();
      },
      onError: (_) => onError(),
      onDone: onDone,
    );
    return this.session = session;
  }

  bool _add(SpeechUpdate update) {
    final transcript = writer.transcript;
    final (text, language) = (transcript.running, transcript.language);
    writer.add(update, offset: offset);
    _unfinished.follow(update, piecesBefore: transcript.pieces.length);
    return update.pieces.isNotEmpty ||
        transcript.running != text ||
        transcript.language != language;
  }
}
