import 'package:voicerra/models/note.dart';
import 'package:voicerra/utils/format.dart';

String calmNoteDetail(Note note) => [
  formatDay(note.createdTime, DateTime.now()),
  if (note.source?.phrase.isNotEmpty ?? false) note.source!.phrase,
].join(', ');

String studioNoteDetail(Note note) => [
  formatDay(note.createdTime, DateTime.now()),
  ?note.source?.label,
].join('  ·  ');
