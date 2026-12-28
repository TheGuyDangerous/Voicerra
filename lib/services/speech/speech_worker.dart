import 'dart:isolate';

import 'package:sherpa_onnx/sherpa_onnx.dart';
import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/live_recognizer.dart';
import 'package:voicerra/services/speech/recording_reader.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/speech_decoder.dart';
import 'package:voicerra/services/speech/voice_detector.dart';

class SpeechWorker {
  final SendPort _replies;
  final String _folder;
  final ReceivePort _commands = ReceivePort();
  final Map<int, SpeechDecoder> _decoders = {};
  OnlineRecognizer? _model;

  SpeechWorker(this._replies, this._folder);

  static void start((SendPort, String, String?) setup) {
    final (replies, folder, library) = setup;
    initBindings(library);
    final worker = SpeechWorker(replies, folder);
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

  SpeechDecoder _open(SpeechCommand command) {
    final model = _model ??= LiveRecognizer.load(_folder);
    return _decoders[command.session] = SpeechDecoder(
      recognizer: LiveRecognizer(model, command.language),
      detector: VoiceDetector(_folder),
      language: command.language,
    );
  }

  Future<void> _readFile(SpeechCommand command, SpeechDecoder decoder) async {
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
    _model?.free();
    _commands.close();
  }
}
