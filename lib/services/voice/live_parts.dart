import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/services/recordings/trimmed_wav.dart';

class LiveParts {
  final List<Duration> _ends = [];
  String _path = '';
  int _index = 0;
  bool isOpen = true;

  bool get isWaiting => isOpen && _ends.isNotEmpty;
  bool get hasNext => isOpen && _index < _ends.length;
  Duration get start => _index == 0 ? Duration.zero : _ends[_index - 1];

  void add(String path, Duration end) {
    _path = path;
    _ends.add(end);
  }

  void moveOn() => _index++;

  Future<File> cut() async {
    final from = start;
    final end = _ends[_index];
    final folder = await getTemporaryDirectory();
    final file = File(p.join(folder.path, 'reading.wav'));
    await writeTrimmedWav(_path, file.path, start: from, end: end);
    return file;
  }
}
