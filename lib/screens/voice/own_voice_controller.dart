import 'package:flutter/foundation.dart';
import 'package:voicerra/models/consent_text.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/screens/voice/sample_reading.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/utils/screen_awake.dart';

class OwnVoiceController with ChangeNotifier {
  static const String _interrupted =
      'The sample was interrupted. Please start again.';
  static const Duration longest = Duration(seconds: 30);

  final SpeechEngine engine;
  final Microphone microphone;
  final ValueChanged<Sound> onMade;
  final ValueChanged<String> onFailed;
  ConsentText text = ConsentText.english;
  late String sentence = text.sentence();
  SampleReading? reading;
  bool isChecking = false;

  OwnVoiceController({
    required this.engine,
    required this.microphone,
    required this.onMade,
    required this.onFailed,
  });

  int get lettersRead => reading?.lettersRead ?? sentence.length;
  bool get isReading => reading != null && !isChecking;

  void choose(ConsentText next) {
    if (reading != null) return;
    text = next;
    sentence = next.sentence();
    notifyListeners();
  }

  Future<void> start() async {
    if (this.reading != null) return;
    final session = engine.listen(language: text.language);
    final reading = this.reading = SampleReading(sentence, session);
    _show(isChecking: false);
    session.updates.listen(
      (update) => _write(reading, update),
      onError: (_) => _fail(reading),
      onDone: () => _end(reading),
    );
    try {
      await microphone.start(
        onAudio: (audio) => _hear(reading, audio),
        onStep: (step) {
          if (step == ListeningStep.paused) _fail(reading);
        },
        onEnded: () => _fail(reading),
      );
    } catch (_) {
      _fail(reading);
    }
  }

  void finish() {
    if (!isReading) return;
    _show(isChecking: true);
    microphone.stop();
    reading?.session.finish();
  }

  void stop() {
    final session = reading?.session;
    reading = null;
    sentence = text.sentence();
    _show(isChecking: false);
    microphone.stop();
    session?.cancel();
  }

  @override
  void dispose() {
    stop();
    super.dispose();
  }

  void _write(SampleReading reading, SpeechUpdate update) {
    reading.write(update);
    if (this.reading == reading) notifyListeners();
  }

  void _hear(SampleReading reading, Uint8List audio) {
    if (this.reading != reading || isChecking) return;
    reading.hear(audio);
    if (microphone.meter.time > longest) finish();
  }

  void _end(SampleReading reading) {
    if (this.reading != reading) return;
    final problem = isChecking ? reading.problem : _interrupted;
    if (problem != null) return _fail(reading, problem);
    onMade(reading.sample);
    stop();
  }

  void _fail(SampleReading reading, [String problem = _interrupted]) {
    if (this.reading != reading) return;
    stop();
    onFailed(problem);
  }

  void _show({required bool isChecking}) {
    this.isChecking = isChecking;
    keepScreenOn(this, isNeeded: reading != null);
    notifyListeners();
  }
}
