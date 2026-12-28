import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/screens/recorder/recording_editor.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_recordings.dart';
import '../helpers/wav_bytes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late RecordingsDriver driver;
  late RecordingEditor editor;

  Recording recording() => driver.library.recordings.single;
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 400));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final file = RecordingsDriver.record(mockSupportFolder(), 'Lecture');
    file.setLastModifiedSync(DateTime(2026, 5, 4));
    driver = RecordingsDriver();
    editor = RecordingEditor(driver.texts);
    await driver.library.load();
    await driver.library.update(
      recording(),
      (details) => details.copy(
        marks: const [Duration(seconds: 1), Duration(seconds: 7)],
      ),
    );
    await driver.texts.write(recording());
    await settle();
    driver.engine.finishPiece('Good morning.', second: 10);
  });

  Future<void> finishText() async {
    driver.engine.end();
    await settle();
  }

  test('a new name goes to the audio, the details and the text', () async {
    await finishText();
    await editor.rename(recording(), 'Biology');

    expect(recording().file.existsSync(), isTrue);
    expect(driver.rows.saved.keys, ['Biology.wav']);
    expect(recording().marks, hasLength(2));
    expect(driver.library.textOf(recording())!.title, 'Biology');
  });

  test('a new name while the text is written stays', () async {
    await editor.rename(recording(), 'Biology');
    await finishText();

    expect(driver.library.textOf(recording())!.title, 'Biology');
  });

  test('deleting takes everything with it, also while writing', () async {
    final file = recording().file;
    await editor.delete(recording());

    expect(file.existsSync(), isFalse);
    expect(driver.rows.saved, isEmpty);
    expect(driver.savedTexts.saved, isEmpty);
    expect(driver.texts.job, isNull);
  });

  test('a cut moves the text and the marks along', () async {
    await finishText();
    await editor.trim(
      recording(),
      const Duration(seconds: 3),
      const Duration(seconds: 9),
    );

    final header = await readHeader(recording().file);
    expect(header.audioLength, 6 * 200);
    expect(recording().length, const Duration(seconds: 6));
    expect(recording().marks, [const Duration(seconds: 4)]);
    expect(recording().recordedAt, DateTime(2026, 5, 4));
    final (text, pieces) = driver.savedTexts.saved.values.single;
    expect(text.length, const Duration(seconds: 6));
    expect(pieces.single.end, const Duration(seconds: 6));
  });

  test('a failed cut keeps the recording', () async {
    await finishText();
    final cut = editor.trim(recording(), Duration.zero, Duration.zero);
    await expectLater(cut, throwsA(anything));

    expect((await readHeader(recording().file)).audioLength, 2000);
    expect(recording().marks, hasLength(2));
  });
}
