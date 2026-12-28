import 'dart:async';

import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/models/model_worker.dart';
import 'package:voicerra/services/models/steady_work.dart';
import 'package:voicerra/services/voice/voice_setup.dart';
import 'package:voicerra/services/voice/voice_worker.dart';

class VoiceEngine extends LargeModel {
  static const Duration _idleTime = Duration(minutes: 1);

  final Future<String> Function(VoiceKind kind) folderOf;
  final String? library;
  final String onnxLibrary;
  final SteadyWork _work = SteadyWork();
  ModelWorker? _worker;
  VoiceKind? _kind;
  Completer<void>? _busy;
  Completer<Sound>? _reply;
  Future<void> _queue = Future.value();
  Future<void> _closing = Future.value();
  Timer? _idle;

  VoiceEngine({
    required this.folderOf,
    this.library,
    this.onnxLibrary = 'libonnxruntime.so',
  });

  Future<Sound> read(VoiceKind kind, VoiceLine line) {
    _work.start();
    final sound = _queue.then((_) => _read(kind, line));
    _queue = sound.then((_) {}, onError: (_) {});
    return sound;
  }

  @override
  Future<void>? get work => _work.over;

  @override
  Future<void> leave() async {
    await _busy?.future;
    await close();
  }

  Future<void> close() {
    _idle?.cancel();
    final worker = _worker;
    _worker = null;
    if (worker == null) return _closing;
    worker.send(VoiceWorker.stop);
    return _closing = worker.closed;
  }

  Future<Sound> _read(VoiceKind kind, VoiceLine line) async {
    _idle?.cancel();
    _work.start();
    if (_kind != kind || ModelTurn.instance.isWanted) await close();
    if (_worker == null) await ModelTurn.instance.take(this);
    if (_worker == null) await _closing;
    final busy = _busy = Completer();
    try {
      final worker = _worker ??= await _open(kind);
      final reply = _reply = Completer();
      worker.send(line);
      return await reply.future;
    } finally {
      _busy = null;
      busy.complete();
      _work.end();
      _idle = Timer(_idleTime, close);
    }
  }

  Future<ModelWorker> _open(VoiceKind kind) async {
    final folder = await folderOf(kind);
    _kind = kind;
    return ModelWorker.start(
      VoiceWorker.start,
      (replies) => VoiceSetup(
        replies: replies,
        kind: kind,
        folder: folder,
        library: library,
        onnxLibrary: onnxLibrary,
      ),
      onReply: _take,
    );
  }

  void _take(Object reply) {
    if (reply is Sound) return _reply?.complete(reply);
    _reply?.completeError(reply);
  }
}
