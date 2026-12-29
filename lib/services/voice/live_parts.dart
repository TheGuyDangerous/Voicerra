import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:voicerra/services/recordings/trimmed_wav.dart';

class LiveParts {
  static const Duration _headStart = Duration(milliseconds: 600);
  static const Duration _shortStart = Duration(milliseconds: 2500);

  final List<Duration> _ends = [];
  String _path = '';
  int _index = 0;
  File? _cut;
  bool isOpen = true;

  bool get isWaiting => isOpen && _ends.isNotEmpty;
  bool get hasNext => isOpen && _index < _ends.length;
  Duration get start => _index == 0 ? Duration.zero : _ends[_index - 1];

  void add(String path, Duration end) {
    _path = path;
    _ends.add(end);
  }

  void moveOn() => _index++;

  void close() {
    isOpen = false;
    _cut?.delete().ignore();
    _cut = null;
  }

  Future<File> cut() async {
    final from = start;
    final end = _ends[_index];
    if (_index == 0 && end < _shortStart) {
      await Future<void>.delayed(_headStart);
    }
    final folder = await getTemporaryDirectory();
    final name = 'reading-${p.basename(_path)}';
    final file = _cut = File(p.join(folder.path, name));
    await writeTrimmedWav(_path, file.path, start: from, end: end);
    return file;
  }
}
