import 'dart:io';
import 'dart:math';

import 'package:path/path.dart' as p;

const String partsSuffix = '.parts';

class FileParts {
  final String path;
  final int bytes;
  final int partBytes;

  FileParts(this.path, {required this.bytes, int? partBytes})
    : partBytes = partBytes ?? (Platform.isIOS ? 8 : 16) * 1000 * 1000;

  Directory get folder => Directory('$path$partsSuffix');
  File get joined => File('$path.part');
  int get count => (bytes / partBytes).ceil();
  bool get isInstalled => File(path).statSync().size == bytes;
  bool get isComplete => missing().isEmpty;
  int get receivedBytes =>
      missing().fold(bytes, (sum, index) => sum - bytesOf(index));

  File file(int index) => File(p.join(folder.path, '$index'));
  int start(int index) => index * partBytes;
  int end(int index) => min(start(index) + partBytes, bytes);
  int bytesOf(int index) => end(index) - start(index);

  List<int> missing() {
    if (isInstalled) return [];
    final joinedBytes = joined.statSync().size;
    return [
      for (int i = 0; i < count; i++)
        if (joinedBytes < end(i) && file(i).statSync().size != bytesOf(i)) i,
    ];
  }

  Future<void> join() async {
    final target = await joined.open(mode: FileMode.append);
    try {
      for (int i = 0; i < count; i++) {
        final part = file(i);
        if (!part.existsSync()) continue;
        await target.setPosition(start(i));
        await for (final piece in part.openRead()) {
          await target.writeFrom(piece);
        }
        await target.flush();
        await part.delete();
      }
    } finally {
      await target.close();
    }
    if (folder.existsSync()) await folder.delete(recursive: true);
  }

  Future<void> delete() async {
    for (final entity in [File(path), joined, folder]) {
      if (entity.existsSync()) await entity.delete(recursive: true);
    }
  }
}
