import 'dart:async';
import 'dart:isolate';

import 'package:voicerra/models/speech_command.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/models/model_worker.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_sessions.dart';
import 'package:voicerra/services/speech/speech_worker.dart';

class SpeechEngine implements LargeModel {
  static const SpeechCommand _closeCommand = SpeechCommand(SpeechAction.close);

  final Future<String> Function() folder;
  final String? library;
  final void Function((SendPort, String, String?) setup) work;
  late final SpeechSessions _sessions = SpeechSessions(
    onStuck: _drop,
    onIdle: close,
  );
  Future<ModelWorker>? _worker;
  Future<void> _closing = Future.value();
  int _lastId = 0;

  SpeechEngine({
    required this.folder,
    this.library,
    this.work = SpeechWorker.start,
  });

  SpeechSession listen({String language = ''}) =>
      _start(SpeechAction.listen, language);

  SpeechSession transcribe(String path, {String language = ''}) =>
      _start(SpeechAction.readFile, language, path);

  @override
  Future<void> leave() async {
    await _sessions.done;
    await close();
  }

  Future<void> close() {
    _sessions.stopWaiting();
    final worker = _worker;
    _worker = null;
    return worker == null ? _closing : _closing = _close(worker);
  }

  SpeechSession _start(SpeechAction action, String language, [String? path]) {
    final session = SpeechSession(++_lastId, _send);
    final (id, file) = (session.id, path ?? '');
    _sessions.add(session);
    _send(SpeechCommand(action, session: id, language: language, path: file));
    return session;
  }

  Future<void> _send(SpeechCommand command) async {
    if (command.action == SpeechAction.finish) {
      _sessions.finish(command.session);
    }
    try {
      (await (_worker ??= _watch(_open()))).send(command);
    } catch (error) {
      _worker = null;
      _sessions.take(SpeechReply(command.session, error: '$error'));
    }
  }

  Future<ModelWorker> _open() async {
    await ModelTurn.instance.take(this);
    final path = await folder();
    return ModelWorker.start(
      work,
      (replies) => (replies, path, library),
      onReply: (reply) => _sessions.take(reply as SpeechReply),
    );
  }

  Future<ModelWorker> _watch(Future<ModelWorker> opened) {
    opened.then((worker) => worker.closed).then((_) {
      if (_worker == opened) _drop();
    }).ignore();
    return opened;
  }

  void _drop() {
    _worker?.then((worker) => worker.send(_closeCommand)).ignore();
    _worker = null;
    _sessions.fail('The engine stopped');
  }

  Future<void> _close(Future<ModelWorker> opened) async {
    final worker = await opened;
    worker.send(_closeCommand);
    await worker.closed;
  }
}
