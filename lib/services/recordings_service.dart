import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/utils/wav.dart';

class RecordingsService {
  static const int sampleRate = 48000;

  const RecordingsService();

  Future<Directory> _folder() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'audios')).create(recursive: true);
  }

  Future<File> draft() async {
    final support = await getApplicationSupportDirectory();
    return File(p.join(support.path, 'draft.wav'));
  }

  Future<List<File>> list() async {
    final folder = await _folder();
    final files = folder.listSync().whereType<File>().toList();
    files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
    return files;
  }

  Future<File> save(String title) async {
    final folder = await _folder();
    return (await draft()).rename(freePath(folder.path, title));
  }

  Future<bool> recoverDraft() async {
    final file = await draft();
    if (!file.existsSync()) return false;
    final recordedAt = file.lastModifiedSync();
    final hasAudio = await repairWav(file, sampleRate);
    if (hasAudio) {
      await save(recordingTitle('', recordedAt));
    } else {
      await file.delete();
    }
    return hasAudio;
  }

  Future<File> rename(File file, String title) {
    if (p.basenameWithoutExtension(file.path) == title) {
      return Future.value(file);
    }
    return file.rename(freePath(file.parent.path, title));
  }
}
