import 'package:flutter/foundation.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/texts/text_writer.dart';

class ListeningTalk {
  static const String failed = 'Voicerra stopped listening. Please try again.';
  static const String unsaved = 'The text could not be saved.';

  final TextWriter writer;
  final Duration offset;
  SpeechSession? session;

  ListeningTalk(this.writer) : offset = writer.transcript.length;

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
    return update.pieces.isNotEmpty ||
        transcript.running != text ||
        transcript.language != language;
  }
}
