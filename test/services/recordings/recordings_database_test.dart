import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/services/recordings/recordings_database.dart';

void main() {
  late RecordingsDatabase database;

  setUp(() async {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    databaseFactory = databaseFactoryFfiNoIsolate;
    await databaseFactory.setDatabasesPath(folder.path);
    database = RecordingsDatabase();
  });

  test('keeps marks, length and text of a recording', () async {
    await database.save(
      const RecordingDetails(
        name: 'Lecture.wav',
        length: Duration(minutes: 2),
        marks: [Duration(seconds: 5), Duration(milliseconds: 70250)],
        textId: 12,
        step: RecordingStep.written,
        tries: 1,
        language: 'hi-IN',
      ),
    );

    final details = (await database.read()).single;
    expect(details.length, const Duration(minutes: 2));
    expect(details.marks.last, const Duration(milliseconds: 70250));
    expect(details.textId, 12);
    expect(details.language, 'hi-IN');
    expect(details.step, RecordingStep.written);
  });

  test('a new name takes the place of the old one', () async {
    const details = RecordingDetails(name: 'Lecture.wav');
    await database.save(details);
    await database.save(details.copy(name: 'Talk.wav'), oldName: 'Lecture.wav');

    expect((await database.read()).single.name, 'Talk.wav');
    expect((await database.read()).single.marks, isEmpty);

    await database.delete('Talk.wav');
    expect(await database.read(), isEmpty);
  });
}
