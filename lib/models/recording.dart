import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:voicerra/models/recording_details.dart';

class Recording {
  final File file;
  final RecordingDetails details;
  final DateTime recordedAt;
  final int bytes;

  const Recording({
    required this.file,
    required this.details,
    required this.recordedAt,
    required this.bytes,
  });

  factory Recording.of(File file, RecordingDetails details) {
    final stat = file.statSync();
    return Recording(
      file: file,
      details: details,
      recordedAt: stat.modified,
      bytes: stat.size,
    );
  }

  String get name => details.name;
  String get title => p.basenameWithoutExtension(file.path);
  Duration get length => details.length;
  List<Duration> get marks => details.marks;
}
