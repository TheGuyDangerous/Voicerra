import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/utils/wav_length.dart';

class RecordingDrafts {
  static const String _name = RecordingsService.draftName;

  final RecordingLibrary library;

  const RecordingDrafts(this.library);

  Future<File> file() => library.files.draft();

  Future<String> open() async {
    await recover();
    return (await file()).path;
  }

  Future<void> keepMarks(List<Duration> marks) =>
      library.database.save(RecordingDetails(name: _name, marks: marks));

  Future<Recording> save(String title) async =>
      _add(await library.files.save(recordingTitle(title, DateTime.now())));

  Future<Recording?> recover() async {
    final file = await library.files.recoverDraft();
    if (file != null) return _add(file);
    await forgetMarks();
    return null;
  }

  Future<void> forgetMarks() => library.database.delete(_name);

  Future<Recording> _add(File file) async {
    final rows = await library.database.read();
    final marks = [
      for (final row in rows)
        if (row.name == _name) ...row.marks,
    ];
    final details = RecordingDetails(
      name: p.basename(file.path),
      length: await wavLength(file.path),
      marks: marks,
    );
    final recording = await library.add(file, details);
    await forgetMarks();
    return recording;
  }
}
