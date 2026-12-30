import 'dart:isolate';

import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/recording_reader.dart';
import 'package:voicerra/services/speech/sound_decoder.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/speech_models.dart';

class SpeechWorker {
  final SendPort _replies;
  final ReceivePort _commands = ReceivePort();
  final Map<int, SoundDecoder> _decoders = {};
  final SpeechModels _models;

  SpeechWorker(this._replies, this._models);

  static void start((SendPort, String, String?) setup) {
    final (replies, folder, library) = setup;
    final worker = SpeechWorker(replies, SpeechModels(folder, library));
    worker._commands.cast<SpeechCommand>().listen(worker._obey);
    replies.send(worker._commands.sendPort);
  }

  Future<void> _obey(SpeechCommand command) async {
    final session = command.session;
    try {
      switch (command.action) {
        case SpeechAction.listen:
          _open(command);
        case SpeechAction.readFile:
          await _readFile(command, _open(command));
        case SpeechAction.hear:
          _reply(session, _decoders[session]?.hear(samplesOf(command.audio!)));
        case SpeechAction.finish:
          _reply(session, _decoders[session]?.finish());
          _end(session);
        case SpeechAction.cancel:
          _end(session);
        case SpeechAction.close:
          _close();
      }
    } catch (error) {
      _replies.send(SpeechReply(session, error: '$error'));
      _end(session);
    }
  }

  SoundDecoder _open(SpeechCommand command) {
    if (_decoders.isEmpty) _models.closeOthers(command);
    return _decoders[command.session] = _models.open(command);
  }

  Future<void> _readFile(SpeechCommand command, SoundDecoder decoder) async {
    final reader = await RecordingReader.open(command.path);
    try {
      while (_decoders[command.session] == decoder) {
        final audio = await reader.next();
        if (_decoders[command.session] != decoder) return;
        final update = audio == null ? decoder.finish() : decoder.hear(audio);
        _reply(command.session, update, total: reader.length);
        if (audio == null) return _end(command.session);
        await Future<void>.delayed(Duration.zero);
      }
    } finally {
      await reader.close();
    }
  }

  void _reply(int session, SpeechUpdate? update, {Duration? total}) {
    if (update == null) return;
    _replies.send(SpeechReply(session, update: update, total: total));
  }

  void _end(int session) {
    _decoders.remove(session)?.close();
    _replies.send(SpeechReply(session));
  }

  void _close() {
    _decoders.keys.toList().forEach(_end);
    _models.close();
    _commands.close();
  }
}
