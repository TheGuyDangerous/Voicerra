import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

String recordingTitle(String input, DateTime now) {
  final title = input.trim();
  if (title.isNotEmpty) return title;
  return 'Recording_${DateFormat('h_mm a - EEE, d MMM, yyyy').format(now)}';
}

String freePath(String folder, String title) {
  String path = p.join(folder, '$title.wav');
  for (int copy = 2; File(path).existsSync(); copy++) {
    path = p.join(folder, '$title ($copy).wav');
  }
  return path;
}
