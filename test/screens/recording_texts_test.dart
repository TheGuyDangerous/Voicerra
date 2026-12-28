import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/models/recording_step.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_recordings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;
  late RecordingsDriver driver;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    folder = mockSupportFolder();
    driver = RecordingsDriver();
    RecordingsDriver.record(folder, 'Lecture');
    RecordingsDriver.record(folder, 'Talk');
    await driver.library.load();
  });

  Recording recording(String title) =>
      driver.library.recordings.firstWhere((other) => other.title == title);

  RecordingStep step(String title) => driver.library.stepOf(recording(title));

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 500));

  test('writes one text after the other', () async {
    await driver.texts.write(recording('Lecture'));
    await driver.texts.write(recording('Talk'));
    await settle();
    expect(driver.texts.isWriting(recording('Lecture')), isTrue);
    expect(step('Talk'), RecordingStep.waiting);

    driver.engine.finishPiece('Good morning.', second: 4);
    driver.engine.end();
    await settle();

    final text = driver.library.textOf(recording('Lecture'))!;
    expect((text.title, text.opening), ('Lecture', 'Good morning.'));
    expect(driver.texts.isWriting(recording('Talk')), isTrue);
    driver.engine.end();
    await settle();
    expect(step('Talk'), RecordingStep.silent);
    expect(driver.texts.job, isNull);
  });

  test('goes on after the app was closed, into the same text', () async {
    await driver.texts.write(recording('Lecture'));
    await settle();
    driver.engine.finishPiece('Half of', second: 2);
    await settle();

    await driver.library.load();
    final next = driver.newTexts();
    await next.goOn();
    await settle();
    driver.engine.finishPiece('The whole text.', second: 9);
    driver.engine.end();
    await settle();

    expect(driver.savedTexts.saved.values.single.$1.opening, 'The whole text.');
    expect(step('Lecture'), RecordingStep.written);
  });

  test('gives up when the app was closed again and again', () async {
    await driver.library.update(
      recording('Lecture'),
      (details) => details.copy(step: RecordingStep.waiting, tries: 3),
    );
    await driver.texts.goOn();

    expect(step('Lecture'), RecordingStep.failed);
    expect(driver.engine.sent, isEmpty);
  });

  test('only shows that a text can be made without the model', () async {
    driver.models.isReady = false;
    await driver.texts.write(recording('Lecture'));

    expect(step('Lecture'), RecordingStep.open);
    expect(driver.engine.sent, isEmpty);
  });

  test('a broken engine does not stop the others', () async {
    await driver.texts.write(recording('Lecture'));
    await driver.texts.write(recording('Talk'));
    await settle();
    driver.engine.fail('no memory');
    await settle();

    expect(step('Lecture'), RecordingStep.failed);
    expect(driver.texts.isWriting(recording('Talk')), isTrue);
  });
}
