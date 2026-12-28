import 'package:flutter/foundation.dart';
import 'package:voicerra/models/consent_text.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/screens/voice/sample_reading.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/utils/screen_awake.dart';

class OwnVoiceController with ChangeNotifier {
  static const String _interrupted = 'Interrupted. Please start again.';
  static const Duration _longest = Duration(seconds: 30);

  final SpeechEngine engine;
  final Microphone microphone;
  final ValueChanged<Sound> onMade;
  final ValueChanged<String> onFailed;
  ConsentText text = ConsentText.english;
  late String sentence = text.sentence();
  SampleReading? reading;
  bool isChecking = false;

  OwnVoiceController(
    this.engine,
    this.microphone, {
    required this.onMade,
    required this.onFailed,
  });

  int get lettersRead => reading?.lettersRead ?? sentence.length;
  bool get isReading => reading != null && !isChecking;

  void choose(ConsentText next) {
    if (reading != null) return;
    text = next;
    stop();
  }

  Future<void> start() async {
    if (this.reading != null) return;
    final session = engine.listen(language: text.language);
    final reading = this.reading = SampleReading(sentence, session);
    reading.follow(onChanged: notifyListeners, onFailed: _fail, onDone: _end);
    _show(isChecking: false);
    try {
      await microphone.start(
        onAudio: (audio) => _hear(reading, audio),
        onStep: (step) {
          if (step == ListeningStep.paused) _fail();
        },
        onEnded: _fail,
      );
    } catch (_) {
      if (this.reading == reading) _fail();
    }
  }

  void finish() {
    if (!isReading) return;
    _show(isChecking: true);
    microphone.stop();
    reading?.session.finish();
  }

  void stop() {
    reading?.cancel();
    reading = null;
    sentence = text.sentence();
    _show(isChecking: false);
    microphone.stop();
  }

  @override
  void dispose() {
    stop();
    super.dispose();
  }

  void _hear(SampleReading reading, Uint8List audio) {
    if (this.reading != reading || isChecking) return;
    reading.hear(audio);
    if (microphone.meter.time > _longest) finish();
  }

  void _end() {
    final done = reading!;
    final problem = isChecking ? done.problem : _interrupted;
    if (problem != null) return _fail(problem);
    stop();
    onMade(done.sample);
  }

  void _fail([String problem = _interrupted]) {
    stop();
    onFailed(problem);
  }

  void _show({required bool isChecking}) {
    this.isChecking = isChecking;
    keepScreenOn(this, isNeeded: reading != null);
    notifyListeners();
  }
}
