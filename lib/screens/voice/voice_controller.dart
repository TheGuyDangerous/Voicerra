import 'package:flutter/foundation.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/models/voice_work.dart';
import 'package:voicerra/screens/voice/live_reading.dart';
import 'package:voicerra/screens/voice/recording_writer.dart';
import 'package:voicerra/screens/voice/voice_text.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/services/voice/voice_choice.dart';
import 'package:voicerra/services/voice/voice_engine.dart';

class VoiceController with ChangeNotifier {
  final VoiceText text = VoiceText();
  final VoiceChoice choice = VoiceChoice();
  final AudioMaker maker;
  final RecordingWriter writer;
  final LiveReading live = LiveReading();
  List<MadeAudio> made = [];
  bool _isDisposed = false;

  VoiceController({required VoiceEngine engine, required SpeechEngine speech})
    : maker = AudioMaker(engine),
      writer = RecordingWriter(speech) {
    for (final part in _parts) {
      part.addListener(notifyListeners);
    }
    maker.engine.isWaiting.addListener(notifyListeners);
  }

  List<ChangeNotifier> get _parts => [text, choice, maker, writer, live];

  VoiceOrder get order => VoiceOrder(
    title: text.title,
    text: text.text,
    language: text.language,
    voice: choice.value,
  );

  VoiceWork? get work {
    final written = writer.progress;
    if (written != null) return VoiceWork('Writing the words', written);
    final made = maker.progress;
    if (made == null && !live.isOn) return null;
    if (made == 0 && maker.engine.isWaiting.value) {
      return const VoiceWork('Waiting until other work is done', 1);
    }
    return VoiceWork(
      made == null ? 'Reading it to you' : 'Making the audio',
      made ?? 1,
      isReading: live.isOn,
      isPaused: live.isPaused,
    );
  }

  Future<void> load() async {
    await choice.load();
    await loadMade();
  }

  Future<void> loadMade() async {
    made = await const MadeAudioStore().list();
    if (!_isDisposed) notifyListeners();
  }

  Future<MadeAudio?> make(VoiceKind kind) async {
    live.begin();
    MadeAudio? audio;
    try {
      return audio = await maker.make(order, kind, onPart: live.add);
    } finally {
      if (audio == null) live.stop();
    }
  }

  void stop() {
    maker.stop();
    live.stop();
    if (writer.progress != null) writer.stop();
  }

  @override
  void dispose() {
    _isDisposed = true;
    maker.engine.isWaiting.removeListener(notifyListeners);
    for (final part in _parts) {
      part.dispose();
    }
    super.dispose();
  }
}
