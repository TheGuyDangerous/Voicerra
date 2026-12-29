import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/screens/voice/player_controller.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/services/voice/voice_engine.dart';
import 'package:voicerra/services/voice/voice_hello.dart';

class HelloPlayer with ChangeNotifier {
  final VoiceEngine engine;
  final PlayerController _player = PlayerController();
  String? loadingId;
  String? _playingId;
  bool _isDisposed = false;

  HelloPlayer(this.engine) {
    _player.addListener(notifyListeners);
  }

  bool isPlaying(Voice voice) =>
      _player.playingPath != null && _playingId == voice.id;

  Future<void> toggle(Voice voice, VoiceKind kind) async {
    if (loadingId != null) return;
    if (isPlaying(voice)) return _player.stop();
    await _player.stop();
    await MicrophoneTurn.instance.stopListening();
    final file = await _make(voice, kind);
    if (_isDisposed) return;
    _playingId = voice.id;
    await _player.toggle(file);
  }

  Future<File> _make(Voice voice, VoiceKind kind) async {
    _show(voice.id);
    try {
      return await voiceHello(engine, voice, kind);
    } finally {
      _show(null);
    }
  }

  void _show(String? id) {
    loadingId = id;
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _player.dispose();
    super.dispose();
  }
}
