import 'package:flutter/foundation.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recording_job.dart';
import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/speech/speech_engine.dart';

class RecordingTexts with ChangeNotifier {
  static const int _mostTries = 3;
  static final RecordingTexts instance = RecordingTexts(
    RecordingLibrary.instance,
    phoneSpeech,
  );

  final RecordingLibrary library;
  final SpeechEngine engine;
  final ModelStore models;
  final Set<int> _finished = {};
  RecordingJob? job;
  Future<void> _starting = Future.value();
  Future<void> _running = Future.value();

  RecordingTexts(this.library, this.engine, {this.models = const ModelStore()});

  bool isWriting(Recording recording) =>
      job != null && job!.writer.id == _now(recording).details.textId;

  Future<void> write(Recording recording, {String? language}) async {
    final now = _now(recording);
    final isFinished = library.stepOf(now) == RecordingStep.written;
    if (isFinished) _finished.add(now.details.textId!);
    await library.update(recording, (details) => details.waiting(language));
    await goOn();
  }

  Future<void> goOn() {
    final next = _starting.then((_) => _startNext());
    _starting = next.catchError((_) {});
    return next;
  }

  Future<bool> stop(Recording recording) async {
    await _starting;
    final now = _now(recording);
    if (now.details.step != RecordingStep.waiting) return false;
    final isWriting = this.isWriting(now);
    await _setStep(now, RecordingStep.open);
    if (isWriting) job?.stop();
    if (isWriting) await _running;
    return true;
  }

  Future<void> _startNext() async {
    while (job == null) {
      final next = library.oldestWaiting;
      if (next == null) return;
      if (next.details.tries >= _mostTries) {
        await _setStep(next, RecordingStep.failed);
      } else if (await models.isInstalled(speechModel)) {
        await _write(next);
      } else {
        await _setStep(next, RecordingStep.open);
      }
    }
  }

  Future<void> _write(Recording recording) async {
    final job = RecordingJob.of(recording, library.texts, engine);
    await library.update(recording, (details) => details.tried(job.writer.id));
    this.job = job..addListener(notifyListeners);
    _running = job.run().then((_) => _finish(job));
    notifyListeners();
  }

  Future<void> _finish(RecordingJob job) async {
    final recording = library.withText(job.writer.id);
    try {
      if (recording?.details.step == RecordingStep.waiting) {
        await _setStep(recording!, job.nextStep);
      }
    } catch (_) {}
    job.removeListener(notifyListeners);
    this.job = null;
    notifyListeners();
    goOn().ignore();
  }

  Recording _now(Recording recording) =>
      library.at(recording.file) ?? recording;

  Future<void> _setStep(Recording recording, RecordingStep step) {
    final hasOldText = _finished.remove(recording.details.textId);
    final next = hasOldText ? RecordingStep.written : step;
    return library.update(recording, (details) => details.copy(step: next));
  }
}
