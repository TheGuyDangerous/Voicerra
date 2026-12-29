import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/recording_details.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/utils/recording_text_label.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_recordings.dart';
import '../helpers/recording_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late RecordingsDriver driver;

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 500));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    RecordingsDriver.record(mockSupportFolder(), 'Whales');
    driver = RecordingsDriver();
    driver.savedTexts.put(const SavedText(id: 7), RecordingPage.pieces);
    driver.rows.saved['Whales.wav'] = const RecordingDetails(
      name: 'Whales.wav',
      length: Duration(seconds: 10),
      textId: 7,
      step: RecordingStep.written,
    );
    await driver.library.load();
    await driver.texts.write(driver.library.recordings.single);
    await settle();
    driver.engine.finishPiece('Hullo', second: 2);
    await settle();
  });

  void expectOldText() {
    final recording = driver.library.recordings.single;
    expect(driver.savedTexts.saved[7]!.$2, RecordingPage.pieces);
    expect(driver.library.stepOf(recording), RecordingStep.written);
    expect(recordingTextLabel(driver.texts, recording), 'Text is ready');
  }

  test('the old text stays when the new one fails', () async {
    driver.engine.fail('no memory');
    await settle();
    expectOldText();
  });

  test('the old text stays when the new one is stopped', () async {
    await driver.texts.stop(driver.library.recordings.single);
    await settle();
    expectOldText();
  });

  test('a complete new text takes the place of the old one', () async {
    driver.engine.end();
    await settle();
    expect(driver.savedTexts.saved[7]!.$2.single.text, 'Hullo');
  });
}
