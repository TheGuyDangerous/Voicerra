import 'dart:io';

import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/recordings/recordings_database.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

import 'fake_engine.dart';
import 'fake_texts.dart';
import 'fake_translations.dart';
import 'fake_translator.dart';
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
    fakeLibrary(savedTexts),
  );
  late final RecordingTexts texts = newTexts();
  final FakeTranslator translator = FakeTranslator();
  late final LiveTranslation live = LiveTranslation(
    library: library.texts,
    engine: TranslationEngine(
      file: () async => '',
      load: (_) async => translator,
    ),
  );

  RecordingsDriver({bool hasModel = true})
    : models = FakeStore(isReady: hasModel);

  RecordingTexts newTexts() => RecordingTexts(library, engine, models: models);

  static File record(Directory folder, String name, {int seconds = 10}) {
    return File('${folder.path}/audios/$name.wav')
      ..createSync(recursive: true)
      ..writeAsBytesSync(wavBytes(seconds * 200, sampleRate: 100));
  }
}
