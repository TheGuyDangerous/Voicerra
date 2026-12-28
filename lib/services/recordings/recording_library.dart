import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/services/recordings/read_recordings.dart';
import 'package:voicerra/services/recordings/recordings_database.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/services/texts/text_library.dart';

class RecordingLibrary with ChangeNotifier {
  static final RecordingLibrary instance = RecordingLibrary(
    RecordingsDatabase(),
    TextLibrary.instance,
  );

  final RecordingsDatabase database;
  final TextLibrary texts;
  final RecordingsService files = const RecordingsService();
  List<Recording> recordings = [];

  RecordingLibrary(this.database, this.texts) {
    texts.addListener(notifyListeners);
  }

  Future<void> load() async {
    if (texts.texts.isEmpty) await texts.load();
    _show(await readRecordings(database));
  }

  Recording? at(File file) =>
      _firstWhere((recording) => recording.file.path == file.path);

  Recording? withText(int id) =>
      _firstWhere((recording) => recording.details.textId == id);

  Recording? get oldestWaiting {
    final waiting = recordings.where(
      (recording) => recording.details.step == RecordingStep.waiting,
    );
    return waiting.isEmpty ? null : waiting.last;
  }

  SavedText? textOf(Recording recording) {
    if (recording.details.step != RecordingStep.written) return null;
    for (final text in texts.texts) {
      if (text.id == recording.details.textId) return text;
    }
    return null;
  }

  RecordingStep stepOf(Recording recording) {
    final step = recording.details.step;
    if (step != RecordingStep.written) return step;
    return textOf(recording) == null ? RecordingStep.open : step;
  }

  Future<Recording> update(
    Recording recording,
    RecordingDetails Function(RecordingDetails details) change, {
    File? file,
  }) {
    final name = recording.name;
    final now = _firstWhere((other) => other.name == name) ?? recording;
    return add(file ?? now.file, change(now.details), oldName: name);
  }

  Future<Recording> add(
    File file,
    RecordingDetails details, {
    String? oldName,
  }) async {
    final next = Recording.of(file, details);
    _show([next, ..._without(oldName ?? next.name)]);
    await database.save(details, oldName: oldName);
    return next;
  }

  Future<void> remove(Recording recording) async {
    _show(_without(recording.name));
    await database.delete(recording.name);
  }

  void _show(List<Recording> next) {
    recordings = next..sort((a, b) => b.recordedAt.compareTo(a.recordedAt));
    notifyListeners();
  }

  List<Recording> _without(String name) =>
      recordings.where((recording) => recording.name != name).toList();

  Recording? _firstWhere(bool Function(Recording recording) isWanted) {
    for (final recording in recordings) {
      if (isWanted(recording)) return recording;
    }
    return null;
  }
}
