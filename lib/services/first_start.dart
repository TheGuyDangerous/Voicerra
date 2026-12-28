import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/services/recordings_service.dart';

class FirstStart {
  static const String _seenKey = 'welcome_seen';
  static const List<String> _databases = [
    'notes.db',
    'texts.db',
    'recordings.db',
  ];

  const FirstStart();

  Future<bool> isNow() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getKeys().isNotEmpty) return false;
      return !await _hasDatabase() && !await _hasRecording();
    } catch (_) {
      return false;
    }
  }

  Future<void> finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_seenKey, true);
  }

  Future<bool> _hasDatabase() async {
    final folder = await getDatabasesPath();
    for (final name in _databases) {
      if (await databaseExists(p.join(folder, name))) return true;
    }
    return false;
  }

  Future<bool> _hasRecording() async {
    const recordings = RecordingsService();
    if ((await recordings.draft()).existsSync()) return true;
    return (await recordings.list()).isNotEmpty;
  }
}
