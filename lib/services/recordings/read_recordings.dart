import 'package:path/path.dart' as p;
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/services/recordings/recordings_database.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/wav_length.dart';

Future<List<Recording>> readRecordings(RecordingsDatabase database) async {
  final rows = {for (final row in await database.read()) row.name: row};
  final recordings = <Recording>[];
  for (final file in await const RecordingsService().list()) {
    final name = p.basename(file.path);
    RecordingDetails details =
        rows.remove(name) ?? RecordingDetails(name: name);
    if (details.length == Duration.zero) {
      details = details.copy(length: await wavLength(file.path));
      await database.save(details);
    }
    recordings.add(Recording.of(file, details));
  }
  rows.remove(RecordingsService.draftName);
  for (final name in rows.keys) {
    await database.delete(name);
  }
  return recordings;
}
