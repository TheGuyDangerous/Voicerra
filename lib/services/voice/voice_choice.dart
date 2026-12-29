import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/services/voice/own_voices.dart';

class VoiceChoice extends ValueNotifier<Voice> {
  static const String _key = 'reading_voice';

  List<Voice> own = [];
  int _choices = 0;

  VoiceChoice() : super(readyVoices.first);

  List<Voice> get all => [...own, ...readyVoices];

  Future<void> load() async {
    final before = _choices;
    own = await const OwnVoices().list();
    final prefs = await SharedPreferences.getInstance();
    if (before != _choices) return;
    final id = prefs.getString(_key);
    final chosen = all.firstWhere(
      (voice) => voice.id == id,
      orElse: () => readyVoices.first,
    );
    if (chosen.id != value.id) value = chosen;
  }

  Future<void> choose(Voice voice) async {
    _choices++;
    value = voice;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, voice.id);
  }

  Future<void> delete(Voice voice) async {
    await const OwnVoices().delete(voice);
    await load();
  }
}
