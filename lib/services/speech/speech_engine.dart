import 'dart:async';
import 'dart:isolate';

import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_worker.dart';

class SpeechEngine {
  static const Duration _idleTime = Duration(minutes: 1);

  final Future<String> Function() folder;
  final String? library;
  final Map<int, SpeechSession> _sessions = {};
  Future<SendPort>? _worker;
  Timer? _idle;
  int _lastId = 0;

  SpeechEngine({required this.folder, this.library});

  SpeechSession listen({String language = ''}) =>
      _start(SpeechAction.listen, language);

  SpeechSession transcribe(String path, {String language = ''}) =>
      _start(SpeechAction.readFile, language, path);

  Future<void> close() async {
    _idle?.cancel();
    final worker = _worker;
    _worker = null;
    (await worker)?.send(const SpeechCommand(SpeechAction.close));
  }

  SpeechSession _start(
    SpeechAction action,
    String language, [
    String path = '',
  ]) {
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

  Future<SendPort> _open() async {
    final setup = Completer<SendPort>();
    final replies = ReceivePort();
    replies.listen((message) {
      if (message is SendPort) setup.complete(message);
      if (message is SpeechReply) _take(message);
      if (message != null) return;
      replies.close();
      if (!setup.isCompleted) setup.completeError('The engine did not start');
    });
    await Isolate.spawn(SpeechWorker.start, (
      replies.sendPort,
      await folder(),
      library,
    ), onExit: replies.sendPort);
    return setup.future;
  }

  void _take(SpeechReply reply) {
    _sessions[reply.session]?.take(reply);
    if (reply.update != null) return;
    _sessions.remove(reply.session);
    _idle?.cancel();
    if (_sessions.isEmpty) _idle = Timer(_idleTime, close);
  }
}
