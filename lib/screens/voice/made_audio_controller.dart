import 'package:flutter/foundation.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/services/voice/trim_made_audio.dart';

class MadeAudioController with ChangeNotifier {
  MadeAudio audio;
  late AudioPlayerController player = AudioPlayerController(audio.length);
  bool _isDisposed = false;

  MadeAudioController(this.audio);

  Future<void> open({Duration start = Duration.zero}) async {
    if (!_isDisposed) await player.load(audio.path, start: start);
  }

  Future<void> trim(Duration start, Duration end) async {
    final old = player;
    await old.pause();
    final next = await trimMadeAudio(audio, start, end);
    if (_isDisposed) return;
    audio = next;
    player = AudioPlayerController(next.length);
    notifyListeners();
    old.dispose();
  }

  Future<void> delete() async {
    await player.pause();
    await const MadeAudioStore().delete(audio);
  }

  @override
  void dispose() {
    _isDisposed = true;
    player.dispose();
    super.dispose();
  }
}
