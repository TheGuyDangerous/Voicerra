import 'package:flutter/foundation.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/models/voice_work.dart';
import 'package:voicerra/screens/transcribe/file_transcriber.dart';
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
  final FileTranscriber writer;
  List<MadeAudio> made = [];
  bool _isDisposed = false;

  VoiceController({required VoiceEngine engine, required SpeechEngine speech})
    : maker = AudioMaker(engine),
      writer = FileTranscriber(speech) {
    for (final part in _parts) {
      part.addListener(notifyListeners);
    }
  }

  List<ChangeNotifier> get _parts => [text, choice, maker, writer];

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
    return made == null ? null : VoiceWork('Making the audio', made);
  }

  Future<void> load() async {
    await choice.load();
    await loadMade();
  }

  Future<void> loadMade() async {
    made = await const MadeAudioStore().list();
    if (!_isDisposed) notifyListeners();
  }

  void stop() {
    maker.stop();
    if (writer.progress != null) writer.stop();
  }

  @override
  void dispose() {
    _isDisposed = true;
    for (final part in _parts) {
      part.dispose();
    }
    super.dispose();
  }
}
