import 'package:flutter/foundation.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/saved_transcript.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class ListeningController with ChangeNotifier {
  final SpeechEngine engine;
  final Microphone microphone;
  final VoidCallback onFailed;
  final SavedTranscript transcript = SavedTranscript();
  ListeningStep step = ListeningStep.off;
  SpeechSession? _session;
  bool _isDisposed = false;

  ListeningController({
    required this.engine,
    required this.microphone,
    required this.onFailed,
  });

  Future<void> load() async {
    await transcript.load();
    if (!_isDisposed) notifyListeners();
  }

  bool get isOn =>
      step == ListeningStep.listening || step == ListeningStep.paused;

  Future<void> start() async {
    if (isOn) return;
    _show(ListeningStep.listening);
    final language = await const SpeechSettings().loadLanguage();
    if (!isOn) return;
    final session = _session = engine.listen(language: language);
    session.updates.listen(
      _add,
      onError: (_) => _fail(session),
      onDone: () => _close(session),
    );
    try {
      await microphone.start(
        onAudio: session.hear,
        onStep: _show,
        onEnded: () => _fail(session),
      );
      if (_session != session || !isOn) await microphone.stop();
    } catch (_) {
      if (isOn) _fail(session);
    }
  }

  Future<void> stop() async {
    if (!isOn) return;
    _show(_session == null ? ListeningStep.off : ListeningStep.finishing);
    await microphone.stop();
    _session?.finish();
  }

  void clear() {
    transcript.clear();
    notifyListeners();
  }

  void _add(SpeechUpdate update) {
    transcript.add(update);
    if (!_isDisposed) notifyListeners();
  }

  void _fail(SpeechSession session) {
    if (_session != session) return;
    stop();
    onFailed();
  }

  void _close(SpeechSession session) {
    if (_session != session) return;
    _session = null;
    if (isOn) microphone.stop();
    _show(ListeningStep.off);
  }

  void _show(ListeningStep next) {
    if (_isDisposed) return;
    step = next;
    WakelockPlus.toggle(enable: isOn).ignore();
    notifyListeners();
  }

  @override
  void dispose() {
    stop();
    _isDisposed = true;
    super.dispose();
  }
}
