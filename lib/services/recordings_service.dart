import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/utils/recording_names.dart';

class RecordingsService {
  const RecordingsService();

  Future<Directory> _folder() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'audios')).create(recursive: true);
  }

  Future<File> draft() async {
    final cache = await getTemporaryDirectory();
    return File(p.join(cache.path, 'temp.wav'));
  }

  Future<List<File>> list() async {
    final folder = await _folder();
    final files = folder.listSync().whereType<File>().toList();
    files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
    return files;
  }

  Future<File> save(File draft, String title) async {
    final folder = await _folder();
    return draft.rename(freePath(folder.path, title));
  }

  Future<File> rename(File file, String title) {
    if (p.basenameWithoutExtension(file.path) == title) {
      return Future.value(file);
    }
    return file.rename(freePath(file.parent.path, title));
  }
}
