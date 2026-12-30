import 'dart:async';

import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/services/models/steady_work.dart';
import 'package:voicerra/services/speech/speech_session.dart';

class SpeechSessions {
  static const Duration longestSilence = Duration(minutes: 1);
  static const Duration _idleTime = Duration(minutes: 1);

  final void Function() onStuck;
  final void Function() onIdle;
  final SteadyWork steady = SteadyWork();
  final Map<int, SpeechSession> _open = {};
  final Set<int> _finishing = {};
  bool _isOnlyTalk = false;
  Completer<void>? _done;
  Timer? _silence;
  Timer? _idle;

  SpeechSessions({required this.onStuck, required this.onIdle});

  Future<void>? get over =>
      _open.isEmpty ? null : (_done ??= Completer()).future;

  void add(SpeechSession session, {bool isTalk = false}) {
    _isOnlyTalk = isTalk && (_open.isEmpty || _isOnlyTalk);
    stopWaiting();
    steady.start();
    _open[session.id] = session;
  }

  void stopWaiting() => _idle?.cancel();

  void finish(int id) {
    if (!_open.containsKey(id)) return;
    _finishing.add(id);
    _watch();
  }

  void take(SpeechReply reply) {
    _open[reply.session]?.take(reply);
    if (reply.update == null) {
      _open.remove(reply.session);
      _finishing.remove(reply.session);
    }
    _watch();
    if (_open.isNotEmpty) return;
    steady.end(isLast: _isOnlyTalk);
    _done?.complete();
    _done = null;
    stopWaiting();
    _idle = Timer(_idleTime, onIdle);
  }

  void fail(String error) {
    for (final id in _open.keys.toList()) {
      take(SpeechReply(id, error: error));
    }
  }

  void _watch() {
    _silence?.cancel();
    if (_finishing.isNotEmpty) _silence = Timer(longestSilence, onStuck);
  }
}
