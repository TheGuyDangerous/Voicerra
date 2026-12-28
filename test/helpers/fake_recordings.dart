import 'dart:io';

import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/recordings/recordings_database.dart';
import 'package:voicerra/services/texts/text_library.dart';

import 'fake_engine.dart';
import 'fake_texts.dart';
import 'installed_model.dart';
import 'wav_bytes.dart';

class FakeRecordings extends RecordingsDatabase {
  final Map<String, RecordingDetails> saved = {};

  @override
  Future<List<RecordingDetails>> read() async => saved.values.toList();

  @override
  Future<void> save(RecordingDetails details, {String? oldName}) async {
    saved.remove(oldName);
    saved[details.name] = details;
  }

  @override
  Future<void> delete(String name) async => saved.remove(name);
}

class RecordingsDriver {
  final FakeRecordings rows = FakeRecordings();
  final FakeTexts savedTexts = FakeTexts();
  final FakeEngine engine = FakeEngine();
  final FakeStore models;
  late final RecordingLibrary library = RecordingLibrary(
    rows,
    TextLibrary(savedTexts),
  );
  late final RecordingTexts texts = newTexts();

  RecordingsDriver({bool hasModel = true})
    : models = FakeStore(isReady: hasModel);

  RecordingTexts newTexts() => RecordingTexts(library, engine, models: models);

  static File record(Directory folder, String name, {int seconds = 10}) {
    return File('${folder.path}/audios/$name.wav')
      ..createSync(recursive: true)
      ..writeAsBytesSync(wavBytes(seconds * 200, sampleRate: 100));
  }
}
