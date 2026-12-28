import 'package:flutter/foundation.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/home/listening_talk.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_writer.dart';
import 'package:voicerra/utils/screen_awake.dart';

class ListeningController with ChangeNotifier {
  static final ListeningController instance = ListeningController(
    engine: phoneSpeech,
    microphone: Microphone(),
    library: TextLibrary.instance,
  );

  final SpeechEngine engine;
  final Microphone microphone;
  final TextLibrary library;
  final ValueNotifier<bool> isInView = ValueNotifier(true);
  ValueChanged<String>? onFailed;
  ValueChanged<SavedText>? onFinished;
  ListeningStep step = ListeningStep.off;
  ListeningTalk? _talk;

  ListeningController({
    required this.engine,
    required this.microphone,
    required this.library,
  });

  bool get isOn => step.isOn;
  TextWriter? get writer => _talk?.writer;
  Duration get time => (_talk?.offset ?? Duration.zero) + microphone.meter.time;

  Future<void> start([TextWriter? writer]) async {
    if (isOn) return;
    final talk = _talk = ListeningTalk(writer ?? TextWriter(library));
    _show(ListeningStep.listening);
    final language = await SpeechSettings.instance.load();
    if (!isOn || _talk != talk) return;
    final session = talk.follow(
      engine.listen(language: language.code),
      onChanged: notifyListeners,
      onError: () => _fail(talk),
      onDone: () => _close(talk),
    );
    try {
      await microphone.start(
        onAudio: session.hear,
        onStep: _show,
        onEnded: () => _fail(talk),
      );
    } catch (_) {
      if (isOn) _fail(talk);
    }
  }

  Future<void> stop() async {
    final talk = _talk;
    if (!isOn || talk == null) return;
    final session = talk.session;
    _show(session == null ? ListeningStep.off : ListeningStep.finishing);
    talk.writer.save().ignore();
    await microphone.stop();
    session?.finish();
  }

  Future<void> restart() async {
    stop().ignore();
    await start(writer);
  }

  void _fail(ListeningTalk talk) {
    if (_talk != talk) return;
    stop();
    onFailed?.call(ListeningTalk.failed);
  }

  Future<void> _close(ListeningTalk talk) async {
    try {
      await talk.writer.finish();
    } catch (_) {
      onFailed?.call(ListeningTalk.unsaved);
    }
    if (_talk != talk) return;
    if (isOn) microphone.stop().ignore();
    _show(ListeningStep.off);
    _talk = null;
    onFinished?.call(talk.writer.text);
  }

  void _show(ListeningStep next) {
    if (next.isOn != isOn) keepScreenOn(this, isNeeded: next.isOn);
    step = next;
    notifyListeners();
  }
}
