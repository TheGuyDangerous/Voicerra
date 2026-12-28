import 'dart:async';

import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/models/model_worker.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_worker.dart';

class SpeechEngine extends LargeModel {
  static const Duration _idleTime = Duration(minutes: 1);

  final Future<String> Function() folder;
  final String? library;
  final Map<int, SpeechSession> _sessions = {};
  Future<ModelWorker>? _worker;
  Future<void> _closing = Future.value();
  Completer<void>? _done;
  Timer? _idle;
  int _lastId = 0;

  SpeechEngine({required this.folder, this.library});

  SpeechSession listen({String language = ''}) =>
      _start(SpeechAction.listen, language, '');

  SpeechSession transcribe(String path, {String language = ''}) =>
      _start(SpeechAction.readFile, language, path);

  @override
  Future<void>? get work =>
      _sessions.isEmpty ? null : (_done ??= Completer()).future;

  @override
  Future<void> leave() async {
    await work;
    await close();
  }

  Future<void> close() {
    _idle?.cancel();
    final worker = _worker;
    _worker = null;
    return worker == null ? _closing : _closing = _close(worker);
  }

  SpeechSession _start(SpeechAction action, String language, String path) {
    _idle?.cancel();
    final session = SpeechSession(++_lastId, _send);
    _sessions[session.id] = session;
    _send(
      SpeechCommand(
        action,
        session: session.id,
        language: language,
        path: path,
      ),
    );
    return session;
  }

  Future<void> _send(SpeechCommand command) async {
    try {
      (await (_worker ??= _open())).send(command);
    } catch (error) {
      _worker = null;
      _take(SpeechReply(command.session, error: '$error'));
    }
  }

  Future<ModelWorker> _open() async {
    await ModelTurn.instance.take(this);
    final path = await folder();
    return ModelWorker.start(
      SpeechWorker.start,
      (replies) => (replies, path, library),
      onReply: (reply) => _take(reply as SpeechReply),
    );
  }

  Future<void> _close(Future<ModelWorker> opened) async {
    final worker = await opened;
    worker.send(const SpeechCommand(SpeechAction.close));
    await worker.closed;
  }

  void _take(SpeechReply reply) {
    _sessions[reply.session]?.take(reply);
    if (reply.update != null) return;
    _sessions.remove(reply.session);
    _idle?.cancel();
    if (_sessions.isNotEmpty) return;
    _done?.complete();
    _done = null;
    _idle = Timer(_idleTime, close);
  }
}
