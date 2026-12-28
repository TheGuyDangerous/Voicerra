import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/models/transcript.dart';

class SavedTranscript extends Transcript {
  static const String _key = 'home_transcript';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    restore(prefs.getStringList(_key) ?? []);
  }

  @override
  void add(SpeechUpdate update) {
    super.add(update);
    if (update.pieces.isNotEmpty) save();
  }

  @override
  void clear() {
    super.clear();
    save();
  }

  @override
  void keepRunning() {
    if (running.isEmpty) return;
    super.keepRunning();
    save();
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, paragraphs);
  }
}
