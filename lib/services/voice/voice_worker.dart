import 'dart:isolate';

import 'package:sherpa_onnx/sherpa_onnx.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/english_reader.dart';
import 'package:voicerra/services/voice/hindi_reader.dart';
import 'package:voicerra/services/voice/ready_reader.dart';
import 'package:voicerra/services/voice/voice_reader.dart';
import 'package:voicerra/services/voice/voice_setup.dart';

class VoiceWorker {
  static const String stop = 'stop';

  final VoiceSetup _setup;
  final ReceivePort _commands = ReceivePort();
  VoiceReader? _reader;

  VoiceWorker(this._setup);

  static void start(VoiceSetup setup) {
    final worker = VoiceWorker(setup);
    worker._commands.listen(worker._obey);
    setup.replies.send(worker._commands.sendPort);
  }

  Future<void> _obey(Object? command) async {
    if (command is VoiceLine) return _read(command);
    _reader?.close();
    _commands.close();
  }

  Future<void> _read(VoiceLine line) async {
    try {
      final reader = _reader ??= _open();
      _setup.replies.send(await reader.read(line));
    } catch (error) {
      _setup.replies.send('$error');
    }
  }

  VoiceReader _open() {
    final folder = _setup.folder;
    if (_setup.kind != VoiceKind.hindi) initBindings(_setup.library);
    return switch (_setup.kind) {
      VoiceKind.ready => ReadyReader(folder),
      VoiceKind.english => EnglishReader(folder),
      VoiceKind.hindi => HindiReader(folder, library: _setup.onnxLibrary),
    };
  }
}
