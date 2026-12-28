import 'dart:async';
import 'dart:typed_data';

import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/speech_update.dart';

class SpeechSession {
  final int id;
  final void Function(SpeechCommand command) _send;
  final StreamController<SpeechUpdate> _updates = StreamController();
  Duration total = Duration.zero;

  SpeechSession(this.id, this._send);

  Stream<SpeechUpdate> get updates => _updates.stream;

  void hear(Uint8List audio) =>
      _send(SpeechCommand(SpeechAction.hear, session: id, audio: audio));

  void finish() => _send(SpeechCommand(SpeechAction.finish, session: id));

  void cancel() => _send(SpeechCommand(SpeechAction.cancel, session: id));

  void take(SpeechReply reply) {
    if (_updates.isClosed) return;
    final update = reply.update;
    final error = reply.error;
    total = reply.total ?? total;
    if (update != null) _updates.add(update);
    if (error != null) _updates.addError(error);
    if (update == null) _updates.close();
  }
}
