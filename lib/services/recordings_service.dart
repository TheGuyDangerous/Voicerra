import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/utils/wav.dart';

class RecordingsService {
  static const int sampleRate = 48000;
  static const String draftName = 'draft.wav';

  const RecordingsService();

  Future<Directory> _folder() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'audios')).create(recursive: true);
  }

  Future<File> draft() => _beside(draftName);

  Future<File> trimmed() => _beside('trimmed.wav');

  Future<File> _beside(String name) async {
    final support = await getApplicationSupportDirectory();
    return File(p.join(support.path, name));
  }

  Future<List<File>> list() async {
    final folder = await _folder();
    final files = folder.listSync().whereType<File>().toList();
    final times = {for (final file in files) file: file.lastModifiedSync()};
    files.sort((a, b) => times[b]!.compareTo(times[a]!));
    return files;
  }

  Future<File> save(String title) async {
    final folder = await _folder();
    return (await draft()).rename(freePath(folder.path, title));
  }

  Future<File?> recoverDraft() async {
    final file = await draft();
    if (!file.existsSync()) return null;
    final recordedAt = file.lastModifiedSync();
    final hasAudio = await repairWav(file, sampleRate);
    if (hasAudio) return save(recordingTitle('', recordedAt));
    await file.delete();
    return null;
  }

  Future<File> rename(File file, String title) {
    if (p.basenameWithoutExtension(file.path) == title) {
      return Future.value(file);
    }
    return file.rename(freePath(file.parent.path, title));
  }
}
